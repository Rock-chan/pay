enum UpiEnum {
  phonePe("phonepe"),
  googlePay("gpay"),
  paytm("paytm"),
  allUPI("AllUPI");

  final String key;

  const UpiEnum(this.key);

  static UpiEnum? fromKey(String key) {
    try {
      return UpiEnum.values.firstWhere((e) => e.key == key);
    } catch (e) {
      return null;
    }
  }
}
