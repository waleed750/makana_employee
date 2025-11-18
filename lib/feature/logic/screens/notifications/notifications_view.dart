part of 'notifications_imports.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DataProvider(
      create: () => NotificationsData(context),
      child: const NotificationsView(),
    );
  }
}

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    final notificationsData = context.readData<NotificationsData>();
    return Scaffold(
      appBar: BuildLightAppBar(title: "notifications".tr()),
      body: BlocBuilder<GenericBloc<List<NotificationBodyModel>>, GenericState<List<NotificationBodyModel>>>(
        bloc: notificationsData.notificationCubit,
        builder: (context, state) {
          if (state is GenericFailedState) {
            return Center(child: Text(state.error));
          } else if (state is GenericNetworkExeptionState) {
            return NetworkExceptionView(
              onRetry: () => notificationsData.getNotifications(),
            );
          } else if (state is GenericUpdateState) {
            if (state.data.isNotEmpty) {
              return ListView.separated(
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(horizontal: AppSize.sW16, vertical: AppSize.sH20),
                controller: notificationsData.scrollController,
                itemCount: state.data.length,
                itemBuilder: (context, index) {
                  return BuildNotificationItem(
                    notification: state.data[index],
                    notificationsData: notificationsData,
                  );
                },
                separatorBuilder: (context, index) => SizedBox(height: AppSize.sH16),
              );
            } else {
              return const BuildNoNotificationItem();
            }
          } else {
            return ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.symmetric(horizontal: AppSize.sW16, vertical: AppSize.sH20),
              itemCount: 8,
              itemBuilder: (context, index) => const NotificationShimmerWidget(),
              separatorBuilder: (context, index) => SizedBox(height: AppSize.sH16),
            );
          }
        },
      ),
    );
  }
}
