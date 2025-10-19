
class Response {
  int? _partnerId;
  int? _partnerInvoiceId;
  int? _partnerShippingId;
  int? _companyId;
  String? _name;
  int? _orderId;

  Response({
    int? partnerId,
    int? partnerInvoiceId,
    int? partnerShippingId,
    int? companyId,
    String? name,
    int? orderId,
  }) {
    _partnerId = partnerId;
    _partnerInvoiceId = partnerInvoiceId;
    _partnerShippingId = partnerShippingId;
    _companyId = companyId;
    _name = name;
    _orderId = orderId;
  }

  int? get partnerId => _partnerId;

  int? get partnerInvoiceId => _partnerInvoiceId;

  int? get partnerShippingId => _partnerShippingId;

  int? get companyId => _companyId;

  String? get name => _name;

  int? get orderId => _orderId;

  Response.fromJson(dynamic json) {
    _partnerId = json['partner_id'];
    _partnerInvoiceId = json['partner_invoice_id'];
    _partnerShippingId = json['partner_shipping_id'];
    _companyId = json['company_id'];
    _name = json['name'];
    _orderId = json['order_id'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['partner_id'] = _partnerId;
    map['partner_invoice_id'] = _partnerInvoiceId;
    map['partner_shipping_id'] = _partnerShippingId;
    map['company_id'] = _companyId;
    map['name'] = _name;
    map['order_id'] = _orderId;
    return map;
  }
}
