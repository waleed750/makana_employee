part of 'provider_main_imports.dart';

class ProviderMain extends StatelessWidget {
  const ProviderMain({super.key});

  @override
  Widget build(BuildContext context) {
    return DataProvider(
      create: () => ProviderMainData(context),
      child: const ProviderMainView(),
    );
  }
}

class ProviderMainView extends StatelessWidget {
  const ProviderMainView({super.key});

  @override
  Widget build(BuildContext context) {
    return GeneralScaffold(
      back: false,
      scaffoldBackgroundColor: Theme.of(context).scaffoldBackgroundColor,
      actions: const [BuildNotificationIcon()],
      leading: FittedBox(
        fit: BoxFit.contain,
        child: Padding(
          padding: EdgeInsetsDirectional.only(start: AppPadding.pW10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('hello'.tr(context: context), style: TextStyleManager.appBarStyle),
              SizedBox(height: AppSize.sH5, width: 100.w),
              Text(
                (context.user.userName.isEmpty) ? 'dear_visitor'.tr(context: context) : context.user.userName,
                style: TextStyleManager.appBarSubStyle,
              ),
            ],
          ),
        ),
      ),
      title: Image.asset(AssetsManager.logo, width: 62.w),
      body: const BuildOrdersListWidget(),
    );
  }
}
