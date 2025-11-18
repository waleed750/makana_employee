part of 'provider_main_imports.dart';

class ProviderMainData {
  ProviderMainData(this.context) {
    getNewOrders(firstTime: true);
    scrollController.addListener(scrollListener);
  }

  final BuildContext context;
  ScrollController scrollController = ScrollController();
  GenericBloc<PaginationModel> paginationCubit =
      GenericBloc<PaginationModel>(PaginationModel());
  GenericBloc<List<OrderModel>> ordersCubit = GenericBloc<List<OrderModel>>([]);

  scrollListener() {
    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent) {
      log("Reached end of list");
      if (paginationCubit.state.data.currentPage <
          paginationCubit.state.data.totalPages) {
        getNewOrders(
            pageNumber: paginationCubit.state.data.currentPage + 1,
            firstTime: false);
      }
    }
  }

  Future<void> getNewOrders(
      {int pageNumber = 1, int pageSize = 10, bool firstTime = false}) async {
    if (pageNumber == 1) ordersCubit.onLoading();
    if (await NetworkInfoImpl().isConnected) {
      if (!context.mounted) return;
      final data = await LogicRepository(context).getOrderByStatus(
          OrderStatus.newOrder,
          pageNumber: pageNumber,
          pageSize: pageSize);
      if (data != null) {
        final pagination = PaginationModel.fromJson(data);
        final orders = data["result"]
            .map<OrderModel>((e) => OrderModel.fromMap(e))
            .toList();
        paginationCubit.onUpdateData(pagination);
        if (firstTime) {
          ordersCubit.onUpdateData(orders);
        } else {
          ordersCubit.onUpdateData([...ordersCubit.state.data, ...orders]);
        }
      } else {
        ordersCubit.onFailedResponse(error: "exception".tr());
      }
    } else {
      await Future.delayed(const Duration(seconds: 2));
      ordersCubit.onNetworkExeption(error: "check_internet".tr());
    }
  }
}
