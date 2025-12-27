/// orderno : "ORD20231027001"
/// createTime : "2023-10-27T10:30:00Z"
/// status : 1
/// amount : 299.99
/// paymentLinks : {"PhonePe UPI":"upi://pay?pa=merchant@phonepe&pn=MerchantName&am=299.99&tr=ORD20231027001","Google Pay":"upi://pay?pa=merchant@gpay&pn=MerchantName&am=299.99&tr=ORD20231027001","AllUPI Apps":"upi://pay?pa=merchant@upi&pn=MerchantName&am=299.99&tr=ORD20231027001"}
library;

class DataEntity {
  DataEntity({this.orderNo, this.createTime, this.status, this.amount, this.paymentLinks});

  DataEntity.fromJson(dynamic json) {
    orderNo = json['orderno'];
    createTime = json['createTime'];
    status = json['status'];
    amount = json['amount'];
    paymentLinks = json['paymentLinks'] != null ? PaymentLinks.fromJson(json['paymentLinks']) : null;
  }

  String? orderNo;
  String? createTime;
  int? status;
  double? amount;
  PaymentLinks? paymentLinks;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['orderno'] = orderNo;
    map['createTime'] = createTime;
    map['status'] = status;
    map['amount'] = amount;
    if (paymentLinks != null) {
      map['paymentLinks'] = paymentLinks?.toJson();
    }
    return map;
  }
}

/// PhonePe UPI : "upi://pay?pa=merchant@phonepe&pn=MerchantName&am=299.99&tr=ORD20231027001"
/// Google Pay : "upi://pay?pa=merchant@gpay&pn=MerchantName&am=299.99&tr=ORD20231027001"
/// AllUPI Apps : "upi://pay?pa=merchant@upi&pn=MerchantName&am=299.99&tr=ORD20231027001"

class PaymentLinks {
  PaymentLinks({this.phonePeUPI, this.googlePay, this.allUPIApps});

  PaymentLinks.fromJson(dynamic json) {
    phonePeUPI = json['PhonePe UPI'];
    payTmPay = json['PayTm Pay'];
    googlePay = json['Google Pay'];
    allUPIApps = json['AllUPI Apps'];
  }

  String? phonePeUPI;
  String? payTmPay;
  String? googlePay;
  String? allUPIApps;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['PhonePe UPI'] = phonePeUPI;
    map['PayTm Pay'] = payTmPay;
    map['Google Pay'] = googlePay;
    map['AllUPI Apps'] = allUPIApps;
    return map;
  }
}
