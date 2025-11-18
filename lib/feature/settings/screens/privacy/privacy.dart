part of 'privacy_imports.dart';

class Privacy extends StatelessWidget {
  const Privacy({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => PrivacyData(context),
      child: const PrivacyView(),
    );
  }
}

class PrivacyView extends StatelessWidget {
  const PrivacyView({super.key});

  @override
  Widget build(BuildContext context) {
    final data = context.read<PrivacyData>();
    return Scaffold(
      appBar: BuildLightAppBar(title: 'privacy_policy'.tr()),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<GenericBloc<String?>, GenericState<String?>>(
          bloc: data.privacyPolicy,
          builder: (context, state) {
            if (state is GenericLoadingState) {
              return Center(child: CustomLoading.showLoadingView());
            } else if (state is GenericFailedState) {
              return Center(child: Text(state.error, style: TextStyle(color: ColorManager.error)));
            } else if (state is GenericNetworkExeptionState) {
              return NetworkExceptionView(onRetry: data.getPrivacyPolicy);
            } else {
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: AppPadding.pW28, vertical: AppPadding.pW28),
                child: Text(state.data!),
              );
            }
          },
        ),
      ),
    );
  }
}
