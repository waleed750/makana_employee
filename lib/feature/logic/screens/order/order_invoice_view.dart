part of 'order_imports.dart';

class OrderInvoice extends StatelessWidget {
  const OrderInvoice(this.invoice, {super.key});

  final InvoiceDetailsModel invoice;

  @override
  Widget build(BuildContext context) {
    return DataProvider(
      create: () => OrderData(),
      child: OrderInvoiceView(invoice: invoice),
    );
  }
}

class OrderInvoiceView extends StatefulWidget {
  const OrderInvoiceView({super.key, required this.invoice});

  final InvoiceDetailsModel invoice;

  @override
  State<OrderInvoiceView> createState() => _OrderInvoiceViewState();
}

class _OrderInvoiceViewState extends State<OrderInvoiceView> {
  @override
  void initState() {
    FlutterDownloaderHelper.instance.listenToDownloadProgress();
    super.initState();
  }

  @override
  void dispose() {
    FlutterDownloaderHelper.instance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.lightAppBarBG,
      body: CustomScrollView(
        slivers: [
          BuildSliverAppbar(collapsedHeight: 80.h),
          SliverPadding(
            padding: EdgeInsets.symmetric(vertical: AppPadding.pH10, horizontal: AppPadding.pW16),
            sliver: SliverList(
              delegate: SliverChildListDelegate(
                [
                  BuildServiceInfoWidget(
                    headerTitle: "order_timing_info".tr(),
                    info: [
                      {"title": "invoice_no".tr(), "value": widget.invoice.invoiceId.toString()},
                      {"title": "date".tr(), "value": widget.invoice.date},
                      {"title": "order_time".tr(), "value": widget.invoice.time},
                      {"title": "order_no".tr(), "value": widget.invoice.orderId.toString()},
                    ],
                  ),
                  SizedBox(height: AppSize.sH10),
                  for (var service in widget.invoice.invoiceInfos) ...[
                    BuildServiceInfoWidget(
                      headerTitle: "provided_service_data".tr(),
                      info: [
                        {"title": "service_name".tr(), "value": service.name},
                        {"title": "price".tr(), "value": service.price.toString()},
                        {"title": "payment_method".tr(), "value": widget.invoice.paymentType},
                      ],
                    ),
                  ],
                  SizedBox(height: AppSize.sH10),
                  BuildTaxNoWodget(
                    no: widget.invoice.commercialNumber,
                    invoiceLink: widget.invoice.invoice,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: DownloadInvoiceWidget(widget.invoice.invoice),
    );
  }
}
