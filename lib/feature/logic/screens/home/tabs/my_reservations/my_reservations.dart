part of 'my_reservations_imports.dart';

class MyReservations extends StatelessWidget {
  const MyReservations({super.key, this.status});

  final OrderStatus? status;

  @override
  Widget build(BuildContext context) {
    return DataProvider(
      create: () => MyReservationsData(context, status: status),
      child: const MyReservationsView(),
    );
  }
}

class MyReservationsView extends StatelessWidget {
  const MyReservationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: BuildLightAppBar(title: 'reservations'.tr(context: context)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppPadding.pW16, vertical: AppPadding.pH20).copyWith(bottom: 0),
        child: SpacedColumnExt.withSpacing(
          spacing: AppSize.sH20,
          children: [const BuildTabBarWidget(), const BuildReservationsListWidget()],
        ),
      ),
    );
  }
}
