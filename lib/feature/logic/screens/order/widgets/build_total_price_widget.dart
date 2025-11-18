part of 'order_widgets_imports.dart';

class BuildTotalPriceWidget extends StatelessWidget {
  const BuildTotalPriceWidget({super.key, this.info});

  final List<Map<String, dynamic>>? info;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppPadding.pW16),
      decoration: BoxDecoration(
        color: ColorManager.lightGrey4,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(blurRadius: 40, color: ColorManager.lightGrey4),
          BoxShadow(blurRadius: 40, color: ColorManager.lightGrey),
        ],
      ),
      child: SpacedColumnExt.withSpacing(
        spacing: AppSize.sH16,
        children: (info ?? [])
            .map(
              (e) => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(e['title']!, style: e['style']),
                  Text('${e['value']!} ${"currency_short".tr()}', style: e['value_style'] ?? e['style']),
                ],
              ),
            )
            .toList(),
      ),
    );
  }
}
