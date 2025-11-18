part of 'provider_more_widgets_imports.dart';

class MoreSection extends StatelessWidget {
  const MoreSection({
    super.key,
    required this.items,
    this.spacing,
    this.backroundColor,
  });

  final List<Map<String, dynamic>> items;
  final double? spacing;
  final Color? backroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: AppPadding.pH14, horizontal: AppPadding.pW16),
      decoration: BoxDecoration(
        color: backroundColor ?? Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(AppSize.sH10),
      ),
      child: SpacedColumnExt.withSpacing(
        spacing: spacing ?? AppSize.sH10,
        mainAxisSize: MainAxisSize.min,
        children: items
            .map(
              (item) => InkWell(
                onTap: item['namedRoute'] is! NamedRoutes
                    ? item['onTap']
                    : () => Go.toNamed(
                          item['namedRoute'],
                          arguments: item['arguments'],
                        ),
                child: Row(
                  children: [
                    Image.asset(item['icon'], width: AppSize.sW30, height: AppSize.sH30),
                    SizedBox(width: AppSize.sW13),
                    Text(
                      item['title'],
                      style: TextStyleManager.titlesStyle.copyWith(
                        color: Colors.black,
                        fontSize: FontSize.s12,
                      ),
                    ),
                    const Spacer(),
                    if (!(item['title'].contains('Logout') || item['title'].contains('خروج')) && item['trailing'] == null) ...[
                      const Icon(Icons.arrow_forward_ios, size: 12),
                    ],
                    if (item['trailing'] != null) ...[item['trailing'] as Widget],
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
