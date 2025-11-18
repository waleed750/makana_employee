part of 'my_reservations_imports.dart';

class MyReservationsData {
  MyReservationsData(this.context, {OrderStatus? status}) {
    print("$status is");
    updateOrdersStatus(status ?? OrderStatus.payOrder);
    scrollController.addListener(scrollListener);
  }

  final BuildContext context;
  GenericBloc<List<OrderModel>> myReservationsCubit =
      GenericBloc<List<OrderModel>>([]);
  ScrollController scrollController = ScrollController();
  GenericBloc<PaginationModel> paginationCubit =
      GenericBloc<PaginationModel>(PaginationModel());
  GenericBloc<OrderStatus> currentStatusCubit =
      GenericBloc<OrderStatus>(OrderStatus.payOrder);

  void scrollListener() {
    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent) {
      log("Reached end of list");
      if (paginationCubit.state.data.currentPage <
          paginationCubit.state.data.totalPages) {
        getOrders(currentStatusCubit.state.data,
            pageNumber: paginationCubit.state.data.currentPage + 1);
      }
    }
  }

  getOrders(OrderStatus status, {int pageNumber = 1, int pageSize = 10}) async {
    if (pageNumber == 1) myReservationsCubit.onLoading();
    if (await NetworkInfoImpl().isConnected) {
      if (!context.mounted) return;
      final data = await LogicRepository(context)
          .getOrderByStatus(status, pageNumber: pageNumber, pageSize: pageSize);
      if (data != null) {
        final pagination = PaginationModel.fromJson(data);
        final orders = data["result"]
            .map<OrderModel>((e) => OrderModel.fromMap(e))
            .toList();
        paginationCubit.onUpdateData(pagination);
        myReservationsCubit
            .onUpdateData([...myReservationsCubit.state.data, ...orders]);
      } else {
        myReservationsCubit.onFailedResponse(error: "exception".tr());
      }
    } else {
      await Future.delayed(const Duration(seconds: 2));
      myReservationsCubit.onNetworkExeption(error: "check_internet".tr());
    }
  }

  Future<void> updateOrdersStatus(OrderStatus status) async {
    myReservationsCubit.onUpdateData([]);
    currentStatusCubit.onUpdateData(status);
    getOrders(status);
  }

  void dispose() {
    currentStatusCubit.close();
    scrollController.dispose();
    myReservationsCubit.close();
  }
}
