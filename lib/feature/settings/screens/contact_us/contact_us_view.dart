part of 'contact_us_imports.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DataProvider(
      create: () => ContactUsData(),
      child: const ContactUsView(),
    );
  }
}

class ContactUsView extends StatelessWidget {
  const ContactUsView({super.key});

  @override
  Widget build(BuildContext context) {
    final contactUsData = context.readData<ContactUsData>();
    return Scaffold(
      appBar: BuildLightAppBar(title: "contact_us".tr(), titleSpacing: 0.0),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: AppPadding.pW16, vertical: AppPadding.pH20),
        child: Column(
          children: [
            const BuildFormSection(),
            SizedBox(height: AppSize.sH18),
            Text(
              "social_hint".tr(context: context),
              style: TextStyleManager.titlesStyle.copyWith(color: ColorManager.lightGrey2),
            ),
            SizedBox(height: AppSize.sH15),
            FutureBuilder<List<SocialModel>>(
              future: contactUsData.getSocialMediaContacts(),
              builder: (context, snapshot) {
                final socials = snapshot.data ?? [];
                return SpacedRowExt.withSpacing(
                  spacing: AppSize.sW10,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: socials
                      .map(
                        (e) => SocialButton(
                          icon: e.icon,
                          onTap: () => Utils.launchURL(url: e.url),
                        ),
                      )
                      .toList(),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBarAlternative(
        padding: EdgeInsets.all(AppPadding.pW16),
        child: LoadingButton(
          btnKey: contactUsData.sendKey,
          backgroundColor: ColorManager.white,
          borderColor: ColorManager.secondary,
          onTap: () => contactUsData.sendMessage(context),
          title: "send".tr(),
        ),
      ),
    );
  }
}
