part of 'order_widgets_imports.dart';

class BuildServiceInfoWidget extends StatelessWidget {
  const BuildServiceInfoWidget({
    super.key,
    required this.headerTitle,
    this.info,
    this.message = '',
    this.backgroundColor,
    this.borderColor,
    this.dividerColor,
    this.textColor,
    this.borderRadius,
    this.mainAxisSpacing = 0.0,
    this.additionalGridItemInfo,
  });

  final String headerTitle;
  final double mainAxisSpacing;
  final List<Map<String, dynamic>>? info;
  final String message;
  final Color? backgroundColor, borderColor, dividerColor, textColor;
  final BorderRadiusGeometry? borderRadius;
  final List<Map<String, dynamic>>? additionalGridItemInfo;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppPadding.pH16),
      decoration: BoxDecoration(
        color: backgroundColor ?? Theme.of(context).cardColor,
        borderRadius: borderRadius ?? BorderRadius.circular(AppSize.sH4),
        border: Border.all(color: borderColor ?? backgroundColor ?? ColorManager.white),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            headerTitle,
            style: TextStyleManager.titlesStyle.copyWith(
              color: textColor ?? ColorManager.black,
            ),
          ),
          SizedBox(height: AppSize.sH16),
          Divider(height: 1, color: dividerColor),
          SizedBox(height: AppSize.sH16),
          if (info != null) ...[
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: mainAxisSpacing,
              childAspectRatio: 164 / 58,
              children: List.generate(info!.length, (index) => _GridElement(info![index], textColor: textColor)),
            ),
          ] else ...[
            Padding(
              padding: EdgeInsets.symmetric(vertical: AppPadding.pH5, horizontal: AppPadding.pW16),
              child: Text(
                message,
                maxLines: 2,
                style: TextStyleManager.tinyStyle.copyWith(
                  fontWeight: FontWeightManager.regular,
                  height: 2,
                  color: textColor,
                ),
              ),
            ),
          ],
          if (additionalGridItemInfo != null) ...[SizedBox(height: AppSize.sH16), ...additionalGridItemInfo!.map((e) => _GridElement(e, textColor: textColor))],
        ],
      ),
    );
  }
}

class _GridElement extends StatelessWidget {
  const _GridElement(this.info, {this.textColor});

  final Map<String, dynamic> info;
  final Color? textColor;

  bool isDate(Map<String, dynamic> info) {
    return info['title']!.contains('تاريخ') || info['title']!.contains(RegExp('date', caseSensitive: false));
  }

  bool isTime(Map<String, dynamic> info) {
    return info['title']!.contains('وقت') || info['title']!.contains(RegExp('time', caseSensitive: false));
  }

  bool isPrice(Map<String, dynamic> info) {
    return (info['title']!.contains('price') || info['title']!.contains('سعر'));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          info['title']!,
          style: TextStyleManager.tinyStyle.copyWith(
            fontWeight: FontWeightManager.regular,
            color: textColor,
          ),
        ),
        SizedBox(height: AppSize.sH6),
        Row(
          children: [
            if (isTime(info)) ...[
              ImageIcon(const AssetImage(AssetsManager.clock), size: 18, color: ColorManager.lightGrey),
              SizedBox(width: AppSize.sW4),
            ],
            if (isDate(info)) ...[
              ImageIcon(const AssetImage(AssetsManager.calendar), size: 18, color: ColorManager.lightGrey),
              SizedBox(width: AppSize.sW4),
            ],
            if (info['value'] is List) ...[
              SpacedColumnExt.withSpacing(
                spacing: 11.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: info['value']
                    .map<Widget>(
                      (e) => Text(
                        e,
                        style: info['value_style'] as TextStyle? ??
                            TextStyleManager.titlesStyle.copyWith(
                              color: textColor ?? ColorManager.black,
                            ),
                      ),
                    )
                    .toList(),
              ),
            ] else ...[
              Flexible(
                child: Text(
                  "${info['value']!} ${isPrice(info) ? "currency".tr() : ""}",
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: info['value_style'] as TextStyle? ??
                      TextStyleManager.titlesStyle.copyWith(
                        color: textColor ?? ColorManager.black,
                      ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
