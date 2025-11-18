part of 'build_profile_w_imports.dart';

class BuildProfilePic extends StatelessWidget {
  const BuildProfilePic({super.key});

  @override
  Widget build(BuildContext context) {
    final personalData = context.read<PersonalData>();
    return BlocBuilder<GenericBloc<File?>, GenericState<File?>>(
      bloc: personalData.profileImageCubit,
      builder: (context, state) {
        return Center(
          child: Stack(
            clipBehavior: Clip.none,
            alignment: AlignmentDirectional.centerEnd,
            children: [
              BlocBuilder<UserCubit, UserState>(
                builder: (context, userState) {
                  return Container(
                    width: 74.w,
                    height: 74.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: ColorManager.card,
                      image: state.data != null
                          ? DecorationImage(image: FileImage(state.data!), fit: BoxFit.cover)
                          : userState.model.imgProfile.isNotEmpty
                              ? DecorationImage(image: CachedNetworkImageProvider(userState.model.imgProfile), fit: BoxFit.cover)
                              : null,
                    ),
                  );
                },
              ),
              PositionedDirectional(
                end: -10.w,
                child: InkWell(
                  onTap: personalData.setImage,
                  child: Container(
                    width: 25.w,
                    height: 25.w,
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: ColorManager.secondary,
                      border: Border.all(color: ColorManager.white),
                    ),
                    child: Image.asset(AssetsManager.edit, color: ColorManager.white),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
