part of 'profile_imports.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => ShiftsData(context)),
        RepositoryProvider(create: (context) => PersonalData()..initScreen(context)),
        RepositoryProvider(create: (context) => ProfileData()),
      ],
      child: const ProfileView(),
    );
  }
}

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final profileData = context.read<ProfileData>();
    final personalData = context.read<PersonalData>();
    final shiftsData = context.read<ShiftsData>();
    return Scaffold(
      appBar: BuildLightAppBar(title: "personal_account".tr()),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: AppPadding.pW16, vertical: AppPadding.pH16),
        child: Column(
          children: [
            const BuildTabBarWidget(),
            SizedBox(height: AppSize.sH16),
            BlocBuilder<GenericBloc, GenericState>(
              bloc: profileData.currentTabCubit,
              builder: (context, state) => profileData.sections[state.data],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BlocBuilder<GenericBloc, GenericState>(
        bloc: profileData.currentTabCubit,
        builder: (context, state) {
          return BottomNavBarAlternative(
            padding: EdgeInsets.symmetric(vertical: 23.h, horizontal: 16.w).copyWith(top: state.data == 0 ? 0 : 23.h),
            color: Theme.of(context).cardColor,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (state.data == 0) ...[
                  TextButton(
                    onPressed: () => showModalBottomSheet(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(9)),
                      ),
                      builder: (_) => const ChangePassword(),
                      showDragHandle: true,
                      isScrollControlled: true,
                    ),
                    child: Text("change_password".tr()),
                  ),
                ],
                SizedBox(
                  width: double.infinity,
                  child: LoadingButton(
                    btnKey: personalData.saveButtonKey,
                    onTap: () {
                      if (state.data == 0) {
                        personalData.saveUserChanges(context);
                      } else {
                        shiftsData.updateShifts();
                      }
                    },
                    title: "save_changes".tr(),
                    height: 56.h,
                    textColor: ColorManager.black,
                    backgroundColor: ColorManager.white,
                    borderColor: ColorManager.secondary,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
