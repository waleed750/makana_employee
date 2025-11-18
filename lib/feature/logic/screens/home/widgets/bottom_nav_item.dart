part of 'home_widget_imports.dart';

class BuildTabItem extends StatelessWidget {
  final GenericBloc<int> indexBloc;
  final String title;
  final String bNVIcon;
  final int index;
  final HomeData homeData;
  final Function()? onTap;
  const BuildTabItem({
    super.key,
    required this.title,
    required this.bNVIcon,
    required this.index,
    required this.indexBloc,
    required this.homeData,
    this.onTap,
    // required this.isClicked,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              bNVIcon,
              scale: 3.7,
              color: index == indexBloc.state.data
                  ? ColorManager.primary
                  : ColorManager.hints,
            ),
            SizedBox(height: AppSize.sH4),
            Text(
              title,
              style: TextStyleManager.hintFieldStyle.copyWith(
                  color: index == indexBloc.state.data
                      ? ColorManager.primary
                      : ColorManager.hints),
            ),
          ],
        ),
      ),
    );
  }
}
