part of 'lang_widgets_imports.dart';

class LangBody extends StatelessWidget {
  const LangBody({super.key, this.isFromMore = false});

  final bool isFromMore;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Place Holder.
          Image.asset(AssetsManager.mobile, height: isFromMore ? 295.h : null, width: 1.sw),
          //------------------------- TITLE ------------------------------------
          SizedBox(height: 33.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                children: [
                  Text(
                    "welcome".tr(),
                    style: TextStyleManager.titleBoldStyle,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: AppSize.sH7),
                  Text(
                    "choose_language".tr(),
                    style: TextStyleManager.captionStyle,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ],
          ),
          //------------ LANG CARDS ---------------
          SizedBox(height: AppSize.sH33),
          SpacedColumnExt.withSpacing(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: MainData.supportedLocales.reversed.map((e) => BuildLangButton(title: e.languageCode)).toList(),
          ),
          //----- BUTTON -----------------------
        ],
      ),
    );
  }
}
