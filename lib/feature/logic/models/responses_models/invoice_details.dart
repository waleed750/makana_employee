class InvoiceDetailsModel {
  final int orderId;
  final int invoiceId;
  final String date;
  final String time;
  final String paymentType;
  final String commercialNumber;
  final String invoice;
  final List<InvoiceInfo> invoiceInfos;

  InvoiceDetailsModel({
    required this.orderId,
    required this.invoiceId,
    required this.date,
    required this.time,
    required this.paymentType,
    required this.commercialNumber,
    required this.invoice,
    required this.invoiceInfos,
  });

  factory InvoiceDetailsModel.fromJson(Map<String, dynamic> json) {
    var list = json['invoiceInfos'] as List;
    List<InvoiceInfo> invoiceInfoList = list.map((i) => InvoiceInfo.fromJson(i)).toList();

    return InvoiceDetailsModel(
      orderId: json['orderId'],
      invoiceId: json['invoiceId'],
      date: json['date'],
      time: json['time'],
      paymentType: json['paymentType'],
      commercialNumber: json['commercialNumber'],
      invoice: json['invoice'],
      invoiceInfos: invoiceInfoList,
    );
  }
}

class InvoiceInfo {
  final String name;
  final int price;

  InvoiceInfo({
    required this.name,
    required this.price,
  });

  factory InvoiceInfo.fromJson(Map<String, dynamic> json) {
    return InvoiceInfo(
      name: json['name'],
      price: json['price'],
    );
  }
}
