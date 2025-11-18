part of '../feature/logic/screens/home/tabs/provider_main/widgets/customer_main_widgets_imports.dart';

class BuildOrderWidget extends StatelessWidget {
  const BuildOrderWidget(this.order, {super.key});

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        var status = await Go.toNamed(NamedRoutes.order, arguments: order);
        if (status != null && status is OrderStatus) {
          if (context.mounted) {
            context.readData<MyReservationsData>().updateOrdersStatus(status);
          }
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: AppSize.sW16, vertical: AppSize.sH10),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(AppSize.sH5),
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              CachedNetworkImage(
                imageUrl: order.image,
                width: 54.w,
                height: 54.w,
                fit: BoxFit.cover,
                placeholder: (context, child) => Container(height: 54, width: 54, color: Colors.grey[200]),
                errorWidget: (context, url, error) => const SizedBox(height: 54, width: 54, child: Icon(Icons.info)),
              ),
              SizedBox(width: AppSize.sW10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          order.name,
                          style: TextStyleManager.titleBoldStyle.copyWith(fontSize: FontSize.s14),
                        ),
                        Text(
                          order.time,
                          textDirection: TextDirection.ltr,
                          style: TextStyleManager.captionStyle.copyWith(
                            fontSize: FontSize.s10,
                            color: ColorManager.lightGrey,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          order.section,
                          style: TextStyleManager.captionStyle.copyWith(
                            fontSize: FontSize.s10,
                            color: ColorManager.lightGrey, // order.status.contains('B') ? ColorManager.secondary : ColorManager.lightGrey,
                          ),
                        ),
                        RichText(
                          text: TextSpan(
                            text: '${"order_no".tr()} : ',
                            style: TextStyleManager.captionStyle.copyWith(
                              fontSize: FontSize.s10,
                              color: ColorManager.lightGrey,
                            ),
                            children: [
                              TextSpan(
                                text: order.id.toString(),
                                style: TextStyleManager.captionStyle.copyWith(
                                  fontSize: FontSize.s10,
                                  color: ColorManager.black,
                                  fontWeight: FontWeightManager.medium,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
