part of 'notifications_imports.dart';

class NotificationsData {
  NotificationsData(this.context) {
    getNotifications();
    context.read<NotificationsCountCubit>().resetNotificationsCount();
    scrollController.addListener(scrollListener);
  }
  final BuildContext context;

  ScrollController scrollController = ScrollController();
  GenericBloc<PaginationModel> paginationModel = GenericBloc<PaginationModel>(PaginationModel());
  GenericBloc<List<NotificationBodyModel>> notificationCubit = GenericBloc<List<NotificationBodyModel>>([]);

  scrollListener() {
    if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
      if (paginationModel.state.data.currentPage < paginationModel.state.data.totalPages) {
        getNotifications(pageNumber: paginationModel.state.data.currentPage + 1);
      }
    }
  }

  void getNotifications({int pageNumber = 1, int pageSize = 10}) async {
    if (pageNumber == 1) notificationCubit.onLoading();
    if (await NetworkInfoImpl().isConnected) {
      try {
        if (!context.mounted) return;
        var result = await LogicRepository(context).getNotification(pageNumber, pageSize: pageSize);
        if (result != null) {
          final pagination = PaginationModel.fromJson(result);
          final notifications = result["result"].map<NotificationBodyModel>((e) => NotificationBodyModel.fromMap(e)).toList();
          paginationModel.onUpdateData(pagination);
          notificationCubit.onUpdateData([...notificationCubit.state.data, ...notifications]);
        } else {
          notificationCubit.onFailedResponse(error: "exception".tr());
        }
      } catch (e) {
        notificationCubit.onFailedResponse(error: "exception".tr());
      }
    } else {
      await Future.delayed(const Duration(seconds: 2));
      notificationCubit.onNetworkExeption(error: "check_internet".tr());
    }
  }

  void deleteNotification(int id) async {
    final notifications = List<NotificationBodyModel>.from(notificationCubit.state.data);
    final notification = notifications.where((element) => element.id == id).first;
    notificationCubit.onUpdateData(notifications..remove(notification));
    final message = await LogicRepository(context).deleteNotification(id);
    if (message == null) {
      notificationCubit.onUpdateData(
        notifications..insert(notifications.indexOf(notification), notification),
      );
    }
  }

  void dispose(BuildContext context) {
    scrollController.dispose();
    paginationModel.close();
    notificationCubit.close();
    scrollController.removeListener(scrollListener);
  }
}
