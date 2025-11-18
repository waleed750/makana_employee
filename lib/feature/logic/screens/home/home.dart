part of 'home_imports.dart';

class Home extends StatelessWidget {
  const Home({super.key, required this.indexAndOrderStatus});

  final Map<String, dynamic> indexAndOrderStatus;

  @override
  Widget build(BuildContext context) {
    print(indexAndOrderStatus.toString());
    return DataProvider(
      create: () => HomeData(indexAndOrderStatus),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final homeData = context.readData<HomeData>();
    return BlocBuilder<GenericBloc<int>, GenericState<int>>(
      bloc: homeData.changeBnVBloc,
      builder: (context, state) {
        return WillPopScope(
          onWillPop: homeData.onWillPop,
          child: Scaffold(
            backgroundColor: ColorManager.white,
            bottomNavigationBar: const BuildBottomNavBar(),
            body: homeData.views[homeData.changeBnVBloc.state.data],
          ),
        );
      },
    );
  }
}
