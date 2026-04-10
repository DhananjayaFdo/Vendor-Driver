// To parse this JSON data, do
//
//     final userEntity = userEntityFromJson(jsonString);

import 'dart:convert';

UserEntity userEntityFromJson(String str) => UserEntity.fromJson(json.decode(str));

String userEntityToJson(UserEntity data) => json.encode(data.toJson());

class UserEntity {
  String? id;
  String? phoneNumber;
  String? fullName;
  String? profileImageUrl;
  String? countryCode;
  String? role;
  bool? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic deletedAt;
  Country? country;

  UserEntity({this.id, this.phoneNumber, this.fullName, this.profileImageUrl, this.countryCode, this.role, this.isActive, this.createdAt, this.updatedAt, this.deletedAt, this.country});

  factory UserEntity.fromJson(Map<String, dynamic> json) => UserEntity(
    id: json["id"],
    phoneNumber: json["phone_number"],
    fullName: json["full_name"],
    profileImageUrl: json["profile_image_url"],
    countryCode: json["country_code"],
    role: json["role"],
    isActive: json["is_active"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
    country: json["country"] == null ? null : Country.fromJson(json["country"]),
  );

  Map<String, dynamic> toJson() => {"id": id, "phone_number": phoneNumber, "full_name": fullName, "profile_image_url": profileImageUrl, "country_code": countryCode, "role": role, "is_active": isActive, "created_at": createdAt?.toIso8601String(), "updated_at": updatedAt?.toIso8601String(), "deleted_at": deletedAt, "country": country?.toJson()};
}

class Country {
  String? countryCode;
  String? countryName;
  String? currency;
  String? currencySymbol;
  String? timezone;
  String? phoneCode;
  bool? isActive;
  Config? config;
  DateTime? createdAt;
  DateTime? updatedAt;

  Country({this.countryCode, this.countryName, this.currency, this.currencySymbol, this.timezone, this.phoneCode, this.isActive, this.config, this.createdAt, this.updatedAt});

  factory Country.fromJson(Map<String, dynamic> json) => Country(
    countryCode: json["country_code"],
    countryName: json["country_name"],
    currency: json["currency"],
    currencySymbol: json["currency_symbol"],
    timezone: json["timezone"],
    phoneCode: json["phone_code"],
    isActive: json["is_active"],
    config: json["config"] == null ? null : Config.fromJson(json["config"]),
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {"country_code": countryCode, "country_name": countryName, "currency": currency, "currency_symbol": currencySymbol, "timezone": timezone, "phone_code": phoneCode, "is_active": isActive, "config": config?.toJson(), "created_at": createdAt?.toIso8601String(), "updated_at": updatedAt?.toIso8601String()};
}

class Config {
  String? dateFormat;
  dynamic languages;
  String? defaultLanguage;
  dynamic paymentGateways;
  int? taxRate;
  String? distanceUnit;
  String? weightUnit;

  Config({this.dateFormat, this.languages, this.defaultLanguage, this.paymentGateways, this.taxRate, this.distanceUnit, this.weightUnit});

  factory Config.fromJson(Map<String, dynamic> json) => Config(dateFormat: json["date_format"], languages: json["languages"], defaultLanguage: json["default_language"], paymentGateways: json["payment_gateways"], taxRate: json["tax_rate"], distanceUnit: json["distance_unit"], weightUnit: json["weight_unit"]);

  Map<String, dynamic> toJson() => {"date_format": dateFormat, "languages": languages, "default_language": defaultLanguage, "payment_gateways": paymentGateways, "tax_rate": taxRate, "distance_unit": distanceUnit, "weight_unit": weightUnit};
}
