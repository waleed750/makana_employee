// ignore_for_file: file_names

part of 'AboutWidgetsImports.dart';

class BuildAboutView extends StatelessWidget {
  final String text;

  const BuildAboutView({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.pW28, vertical: AppPadding.pH46),
      child: Text(text), // Html(data: text),
    );
  }
}
