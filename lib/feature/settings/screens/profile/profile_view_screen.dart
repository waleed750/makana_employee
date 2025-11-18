part of 'profile_imports.dart';

class ProfileViewScreen extends StatelessWidget {
  const ProfileViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: BuildLightAppBar(title: "personal_account".tr(context: context)),
      body: BlocBuilder<UserCubit, UserState>(
        builder: (context, state) {
          final textStyle = TextStyle(
            color: ColorManager.lightGrey,
            fontSize: FontSize.s12,
            fontWeight: FontWeight.w500,
          );
          final labelStyle = TextStyleManager.titlesStyle.copyWith(
            color: ColorManager.black,
            fontSize: FontSize.s14,
            fontWeight: FontWeight.bold,
          );
          return Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 60.r,
                    backgroundImage: CachedNetworkImageProvider(state.model.imgProfile),
                  ),
                ),
                SizedBox(height: AppSize.sH20),
                Text('name'.tr(), style: labelStyle),
                SizedBox(height: AppSize.sH8),
                Text(state.model.userName, style: textStyle),
                SizedBox(height: AppSize.sH16),
                Text('mobile_no'.tr(), style: labelStyle),
                SizedBox(height: AppSize.sH8),
                Text(state.model.phone, style: textStyle),
              ],
            ),
          );
        },
      ),
    );
  }
}
