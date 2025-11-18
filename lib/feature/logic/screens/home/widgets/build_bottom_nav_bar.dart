part of 'home_widget_imports.dart';

class BuildBottomNavBar extends StatelessWidget {
  const BuildBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final homeData = context.readData<HomeData>();
    final bottomViewPadding = MediaQuery.of(context).viewPadding.bottom;
    return BlocBuilder<GenericBloc, GenericState>(
      bloc: homeData.changeBnVBloc,
      builder: (context, state) {
        return Container(
          height: 50.h + (Platform.isIOS ? AppPadding.pH10 : 0),
          padding: EdgeInsets.only(
            top: AppPadding.pH8,
          ),
          alignment: Alignment.topCenter,
          width: double.infinity,
          decoration: BoxDecoration(
            color: ColorManager.white,
            boxShadow: [
              BoxShadow(
                offset: const Offset(0, -3),
                blurRadius: 6,
                color: ColorManager.lightGrey.withOpacity(0.7),
              )
            ],
          ),
          child: Row(
            children: <Widget>[
              //      BottomNavigationBarItem(
              //   icon: const ImageIcon(AssetImage(AssetsManager.home), size: 25),
              //   label: 'home'.tr(context: context),
              // ),
              // BottomNavigationBarItem(
              //   icon: const ImageIcon(AssetImage(AssetsManager.logo), size: 32),
              //   label: 'my_reservations'.tr(context: context),
              // ),
              // BottomNavigationBarItem(
              //   icon: const ImageIcon(AssetImage(AssetsManager.more), size: 25),
              //   label: 'more'.tr(context: context),
              // ),
              BuildTabItem(
                homeData: homeData,
                index: 0,
                onTap: () => homeData.updateIndex(0),
                indexBloc: homeData.changeBnVBloc,
                title: 'home'.tr(context: context),
                bNVIcon: AssetsManager.home,
              ),
              BuildTabItem(
                homeData: homeData,
                index: 1,
                onTap: () => homeData.updateIndex(1),
                indexBloc: homeData.changeBnVBloc,
                title: 'my_reservations'.tr(),
                bNVIcon: AssetsManager.myReservations,
              ),
              BuildTabItem(
                homeData: homeData,
                index: 2,
                onTap: () => homeData.updateIndex(2),
                indexBloc: homeData.changeBnVBloc,
                title: 'more'.tr(),
                bNVIcon: AssetsManager.more,
              ),
            ],
          ),
        );
      },
    );
  }
}
