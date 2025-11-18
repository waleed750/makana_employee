part of 'customer_main_widgets_imports.dart';

class BuildOrdersListWidget extends StatelessWidget {
  const BuildOrdersListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final providerMainData = context.readData<ProviderMainData>();
    return BlocBuilder<GenericBloc<List<OrderModel>>,
        GenericState<List<OrderModel>>>(
      bloc: providerMainData.ordersCubit,
      builder: (context, state) {
        if (state is GenericFailedState) {
          return Center(child: Text(state.error));
        } else if (state is GenericNetworkExeptionState) {
          return NetworkExceptionView(
              onRetry: () => providerMainData.getNewOrders(firstTime: true));
        } else {
          if (state is GenericUpdateState && state.data.isEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(16.r),
                child: EmptyDataWidget(
                  description: OrderStatus.newOrder.emptyDescription.tr(),
                ),
              ),
            );
          }
          return RefreshIndicator(
            color: ColorManager.primary,
            onRefresh: () => providerMainData.getNewOrders(firstTime: true),
            child: ListView.separated(
              physics: AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(
                  horizontal: AppPadding.pW16, vertical: AppPadding.pH20),
              shrinkWrap: true,
              controller: providerMainData.scrollController,
              itemBuilder: (context, index) {
                if (state is GenericLoadingState)
                  return const BuildOrderShimmerWidget();
                final order = state.data[index];
                return BuildOrderWidget(order);
              },
              separatorBuilder: (_, i) => SizedBox(height: AppSize.sH10),
              itemCount: state is GenericLoadingState ? 4 : state.data.length,
            ),
          );
        }
      },
    );
  }
}
