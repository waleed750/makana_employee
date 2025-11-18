part of 'personal_data_imports.dart';

class PersonalDataSection extends StatelessWidget {
  const PersonalDataSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const PersonalDataView();
  }
}

class PersonalDataView extends StatelessWidget {
  const PersonalDataView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        BuildProfilePic(),
        BuildProfileInput(),
      ],
    );
  }
}
