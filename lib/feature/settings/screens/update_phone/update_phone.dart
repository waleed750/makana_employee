part of 'update_phone_imports.dart';

class UpdatePhone extends StatelessWidget {
  const UpdatePhone({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => UpdatePhoneData(context),
      child: const UpdatePhoneView(),
    );
  }
}

class UpdatePhoneView extends StatelessWidget {
  const UpdatePhoneView({super.key});

  @override
  Widget build(BuildContext context) {
    final data = RepositoryProvider.of<UpdatePhoneData>(context);
    return Scaffold(
      appBar: BuildLightAppBar(title: 'change_phone'.tr()),
      body: Padding(
        padding: EdgeInsets.all(16.r),
        child: BlocBuilder<GenericBloc<int>, GenericState<int>>(
          bloc: data.stepsBloc,
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (state.data == 0) ...[
                  const CheckPasswordStep(),
                ],
                if (state.data == 1) ...[
                  const NewPhoneStep(),
                ],
                if (state.data == 2) ...[
                  const UpdatePhoneStep(),
                ],
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavBarAlternative(
        padding: EdgeInsets.all(16.r),
        color: ColorManager.lightGrey4,
        child: LoadingButton(
          btnKey: data.buttonController,
          loaderColor: ColorManager.white,
          backgroundColor: ColorManager.secondary,
          textColor: ColorManager.white,
          title: 'proceed'.tr(),
          onTap: data.onStepChanged,
        ),
      ),
    );
  }
}
