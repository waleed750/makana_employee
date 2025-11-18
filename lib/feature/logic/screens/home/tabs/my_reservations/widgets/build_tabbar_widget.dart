part of 'my_reservations_widgets_imports.dart';

class BuildTabBarWidget extends StatelessWidget {
  const BuildTabBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final myReservationsData = context.readData<MyReservationsData>();
    return BlocBuilder<GenericBloc<OrderStatus>, GenericState<OrderStatus>>(
      bloc: myReservationsData.currentStatusCubit,
      builder: (context, state) {
        return SpacedRowExt.withSpacing(
          spacing: AppSize.sW10,
          children: OrderStatus.values
              .skip(1)
              .map(
                (e) => Expanded(
                  child: CustomElevatedButton(
                    onPressed: () => myReservationsData.updateOrdersStatus(e),
                    borderColor:
                        state.data == e ? ColorManager.secondary : null,
                    backgroundColor:
                        state.data == e ? ColorManager.white : null,
                    padding: EdgeInsets.zero,
                    title: e.name.tr(context: context),
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }
}
