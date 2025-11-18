part of 'profile_widgets_imports.dart';

class BuildTabBarWidget extends StatelessWidget {
  const BuildTabBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final profileData = context.read<ProfileData>();
    return BlocBuilder<GenericBloc<int>, GenericState<int>>(
      bloc: profileData.currentTabCubit,
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: AppPadding.pW16),
          child: SpacedRowExt.withSpacing(
            spacing: AppSize.sW10,
            children: [
              Expanded(
                child: CustomElevatedButton(
                  onPressed: () => profileData.currentTabCubit.onUpdateData(0),
                  borderColor: state.data == 0 ? ColorManager.secondary : null,
                  fixedSize: Size(1.sw, 36.h),
                  backgroundColor: state.data == 0 ? ColorManager.white : null,
                  padding: EdgeInsets.zero,
                  title: 'personal_data'.tr(context: context),
                ),
              ),
              Expanded(
                child: CustomElevatedButton(
                  onPressed: () => profileData.currentTabCubit.onUpdateData(1),
                  borderColor: state.data == 1 ? ColorManager.secondary : null,
                  backgroundColor: state.data == 1 ? ColorManager.white : null,
                  fixedSize: Size(1.sw, 36.h),
                  padding: EdgeInsets.zero,
                  title: 'shifts'.tr(context: context),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
