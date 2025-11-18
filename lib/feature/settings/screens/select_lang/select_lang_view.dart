part of 'select_lang_imports.dart';

class SelectLangView extends StatefulWidget {
  const SelectLangView({super.key, this.isFromMore = false});

  final bool isFromMore;

  @override
  State<SelectLangView> createState() => _SelectLangViewState();
}

class _SelectLangViewState extends State<SelectLangView> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SelectLangData(context).init();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: widget.isFromMore ? BuildLightAppBar(title: 'language_settings'.tr()) : null,
      body: SafeArea(
        child: Column(
          children: [
            if (widget.isFromMore) ...[SizedBox(height: 34.h)],
            Expanded(child: LangBody(isFromMore: widget.isFromMore)),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBarAlternative(
        padding: EdgeInsets.all(AppPadding.pH16),
        color: ColorManager.darkScaffoldBg,
        child: CustomElevatedButton(
          title: "proceed".tr(),
          borderColor: ColorManager.secondary,
          backgroundColor: ColorManager.white,
          onPressed: () => SelectLangData(context).selectedLanguage(widget.isFromMore),
        ),
      ),
    );
  }
}
