part of 'terms_imports.dart';

class Terms extends StatefulWidget {
  const Terms({super.key});

  @override
  TermsState createState() => TermsState();
}

class TermsState extends State<Terms> with TermsData {
  @override
  void initState() {
    fetchData(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BuildLightAppBar(title: "terms_conditions".tr()),
      body: BlocBuilder<GenericBloc<String>, GenericState<String>>(
        bloc: termsCubit,
        builder: (_, state) {
          if (state is GenericLoadingState) {
            return CustomLoading.showLoadingView();
          } else if (state is GenericFailedState) {
            return Center(child: Text(state.data));
          } else if (state is GenericNetworkExeptionState) {
            return NetworkExceptionView(onRetry: () => fetchData(context));
          } else {
            return BuildTermsView(text: state.data);
          }
        },
      ),
    );
  }
}
