// ignore_for_file: file_names

part of 'TermsWidgetsImports.dart';

class BuildTermsView extends StatelessWidget {
  final String text;

  const BuildTermsView({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.pW28, vertical: AppPadding.pW28),
      child: Text(text), // Html(data: text),
    );
  }
}
