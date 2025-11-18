part of 'my_reservations_widgets_imports.dart';

class BuildReservationsListWidget extends StatelessWidget {
  const BuildReservationsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final myReservationsData = context.readData<MyReservationsData>();
    return Expanded(
      child: BlocBuilder<GenericBloc<OrderStatus>, GenericState<OrderStatus>>(
        bloc: myReservationsData.currentStatusCubit,
        builder: (context, status) {
          print(status.data);
          return BlocBuilder<GenericBloc<List<OrderModel>>,
              GenericState<List<OrderModel>>>(
            bloc: myReservationsData.myReservationsCubit,
            builder: (context, state) {
              if (state is GenericFailedState) {
                return Center(child: Text(state.error));
              } else if (state is GenericNetworkExeptionState) {
                return NetworkExceptionView(
                  onRetry: () => myReservationsData.getOrders(status.data),
                );
              } else {
                if (state is GenericUpdateState && state.data.isEmpty)
                  return Center(
                      child: EmptyDataWidget(
                          description: status.data.emptyDescription.tr()));
                return RefreshIndicator(
                  color: ColorManager.primary,
                  onRefresh: () =>
                      myReservationsData.updateOrdersStatus(status.data),
                  child: SingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.only(bottom: AppPadding.pH20),
                    controller: myReservationsData.scrollController,
                    child: Column(
                      children: List.generate(
                          state is GenericLoadingState ? 4 : state.data.length,
                          (index) {
                        if (state is GenericLoadingState) {
                          return const BuildOrderShimmerWidget();
                        } else {
                          OrderModel order = state.data[index];
                          return BuildOrderWidget(order);
                        }
                      }).joinWith(SizedBox(height: AppSize.sH10)),
                    ),
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }
}
