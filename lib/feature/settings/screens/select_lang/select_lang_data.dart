part of 'select_lang_imports.dart';

class SelectLangData {
  SelectLangData._internal();
  static final SelectLangData _instance = SelectLangData._internal();
  factory SelectLangData(BuildContext context) {
    _instance._context = context;
    return _instance;
  }

  GenericBloc<String> selectLang = GenericBloc('ar');

  late BuildContext _context;

  void init() {
    final locale = Localizations.localeOf(_context);
    selectLang.onUpdateData(locale.languageCode);
  }

  void selectedLanguage([bool isFromMore = false]) async {
    Utils.changeLanguage(selectLang.state.data, Go.navigatorKey.currentContext!);
    isFromMore ? Go.back() : Go.toNamed(NamedRoutes.login);
    if (isFromMore) {
      SettingsRepository(_context).changeLang();
    }
  }
}
