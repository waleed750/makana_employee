part of 'order_widgets_imports.dart';

class BuildTaxNoWodget extends StatelessWidget {
  const BuildTaxNoWodget({
    super.key,
    required this.no,
    required this.invoiceLink,
  });

  final String no;
  final String invoiceLink;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppPadding.pW16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(AppSize.sH4),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  "tax_no".tr(),
                  style: TextStyleManager.titlesStyle.copyWith(
                    color: ColorManager.black,
                    height: 1,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  no,
                  textAlign: TextAlign.center,
                  style: TextStyleManager.primaryStyle.copyWith(
                    color: ColorManager.red,
                    height: 33 / 16,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSize.sH25),
          QrImageView(
            data: invoiceLink,
            version: QrVersions.auto,
            size: 100.0,
          ),
        ],
      ),
    );
  }
}
