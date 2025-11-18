part of 'lang_widgets_imports.dart';

class BuildLangButton extends StatelessWidget {
  const BuildLangButton({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GenericBloc<String>, GenericState<String>>(
      bloc: SelectLangData(context).selectLang,
      builder: (context, selectLangState) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: AppPadding.pW16),
          child: CustomElevatedButton(
            onPressed: () => SelectLangData(context).selectLang.onUpdateData(title.split('-')[0]),
            borderColor: selectLangState.data == title.split('-')[0] ? ColorManager.secondary : null,
            title: "${title}_lang".tr(),
          ),
        );
      },
    );
  }
}
