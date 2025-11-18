part of 'order_widgets_imports.dart';

class OrderDetailsSection extends StatelessWidget {
  const OrderDetailsSection(this.details, {super.key});

  final OrderDetailsModel details;

  @override
  Widget build(BuildContext context) {
    switch (details.orderInfo.orderType) {
      case OrderType.womenOffer:
        return WomanOfferDetails(details);
      case OrderType.manOffer:
        return ManOfferDetails(details);
      case OrderType.manService:
      case OrderType.womenService:
        return ServiceDetails(details);
      case OrderType.packageMan:
      case OrderType.packageWomen:
        return BuildSubscriptionView(details);
      default:
        return const Offstage();
    }
  }
}
