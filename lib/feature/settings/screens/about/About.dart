// ignore_for_file: file_names

part of 'AboutImports.dart';

class About extends StatefulWidget {
  const About({super.key});

  @override
  AboutState createState() => AboutState();
}

class AboutState extends State<About> with AboutData {
  @override
  void initState() {
    fetchData(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BuildLightAppBar(title: "about_app".tr()),
      body: BlocBuilder<GenericBloc<String>, GenericState<String>>(
        bloc: aboutCubit,
        builder: (_, state) {
          if (state is GenericLoadingState) {
            return CustomLoading.showLoadingView();
          } else if (state is GenericFailedState) {
            return Center(child: Text(state.data));
          } else if (state is GenericNetworkExeptionState) {
            return NetworkExceptionView(onRetry: () => fetchData(context));
          } else {
            return BuildAboutView(text: state.data);
          }
        },
      ),
    );
  }
}
