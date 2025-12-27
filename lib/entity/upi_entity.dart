/// logo : ""
/// name : ""
/// url : ""

class UpiEntity {
  UpiEntity({this.logo, this.name, this.url});

  UpiEntity.fromJson(dynamic json) {
    logo = json['logo'];
    name = json['name'];
    url = json['url'];
  }

  String? logo;
  String? name;
  String? url;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['logo'] = logo;
    map['name'] = name;
    map['url'] = url;
    return map;
  }
}
