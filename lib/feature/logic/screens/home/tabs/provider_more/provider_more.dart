part of 'provider_more_imports.dart';

class ProviderMore extends StatefulWidget {
  const ProviderMore({super.key});

  @override
  State<ProviderMore> createState() => _ProviderMoreState();
}

class _ProviderMoreState extends State<ProviderMore> with TickerProviderStateMixin {
  ProviderMoreData providerMoreData = ProviderMoreData();

  @override
  Widget build(BuildContext context) {
    bool auth = Go.navigatorKey.currentContext!.isAuthenticated;
    return Scaffold(
      appBar: BuildLightAppBar(title: "more".tr(context: context)),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: AppPadding.pH20, horizontal: AppPadding.pW16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (auth) ...[
              const _BuildSectionHeader(title: "account_info"),
              SizedBox(height: AppSize.sH10),
              MoreSection(
                items: [
                  {
                    "title": "personal_account".tr(context: context),
                    "icon": AssetsManager.edit_user,
                    "namedRoute": NamedRoutes.profile,
                  },
                ],
              ),
              SizedBox(height: AppSize.sH10),
            ],
            const _BuildSectionHeader(title: "main_settings"),
            SizedBox(height: AppSize.sH10),
            MoreSection(
              items: [
                {
                  "title": "language_settings".tr(context: context),
                  "icon": AssetsManager.lang,
                  "namedRoute": NamedRoutes.selectLang,
                  "arguments": true,
                },
                {
                  "title": "settings".tr(context: context),
                  "icon": AssetsManager.settings,
                  "namedRoute": NamedRoutes.settings,
                },
              ],
            ),
            SizedBox(height: AppSize.sH10),
            const _BuildSectionHeader(title: "main_data"),
            SizedBox(height: AppSize.sH10),
            MoreSection(
              items: [
                {
                  "title": "about_app".tr(context: context),
                  "icon": AssetsManager.question,
                  "namedRoute": NamedRoutes.about,
                },
                {
                  "title": "contact_us".tr(context: context),
                  "icon": AssetsManager.call,
                  "namedRoute": NamedRoutes.contactUs,
                },
                {
                  "title": "terms_conditions".tr(context: context),
                  "icon": AssetsManager.guard,
                  "namedRoute": NamedRoutes.terms,
                },
                {
                  "title": "complaints".tr(context: context),
                  "icon": AssetsManager.guard,
                  "namedRoute": NamedRoutes.complaints,
                },
                {
                  "title": "privacy_policy".tr(context: context),
                  "icon": AssetsManager.guard,
                  "namedRoute": NamedRoutes.privacyPolicy,
                },
              ],
            ),
            SizedBox(height: AppSize.sH10),
            MoreSection(
              backroundColor: ColorManager.secondary.withOpacity(0.1),
              items: [
                {
                  "title": "logout".tr(context: context),
                  "icon": AssetsManager.logout,
                  "namedRoute": "",
                  "onTap": () => showDialog(
                        context: context,
                        builder: (context) => const LogoutDialog(),
                      ),
                },
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BuildSectionHeader extends StatelessWidget {
  const _BuildSectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title.tr(context: context),
      style: TextStyleManager.captionStyle.copyWith(
        fontSize: FontSize.s12,
        fontWeight: FontWeightManager.medium,
      ),
    );
  }
}
