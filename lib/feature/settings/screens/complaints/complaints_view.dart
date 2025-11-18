// ignore_for_file: must_be_immutable

part of 'complaints_imports.dart';

class ComplaintsView extends StatelessWidget {
  const ComplaintsView({super.key});

  @override
  Widget build(BuildContext context) {
    return DataProvider(
      create: () => ComplaintsData(),
      child: Builder(
        builder: (context) {
          final complaintsData = context.readData<ComplaintsData>();
          return Scaffold(
            appBar: BuildLightAppBar(title: "complaints".tr(), centerTitle: false),
            body: Container(
              height: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: AppPadding.pW16, vertical: AppPadding.pH20),
              child: const BuildFormSection(),
            ),
            bottomNavigationBar: BottomNavBarAlternative(
              padding: EdgeInsets.all(AppSize.sW16),
              child: LoadingButton(
                btnKey: complaintsData.sendKey,
                backgroundColor: ColorManager.white,
                borderColor: ColorManager.secondary,
                onTap: () => complaintsData.send(context),
                title: "send".tr(),
              ),
            ),
          );
        },
      ),
    );
  }
}
