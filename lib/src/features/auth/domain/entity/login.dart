// To parse this JSON data, do
//
//     final loginModel = loginModelFromJson(jsonString);

import 'dart:convert';

import 'package:laundry_driver/src/features/entities.dart';

LoginEntity loginModelFromJson(String str) => LoginEntity.fromJson(json.decode(str));

String loginModelToJson(LoginEntity data) => json.encode(data.toJson());

class LoginEntity {
  String? accessToken;
  String? refreshToken;
  UserEntity? user;

  LoginEntity({this.accessToken, this.refreshToken, this.user});

  factory LoginEntity.fromJson(Map<String, dynamic> json) => LoginEntity(accessToken: json["access_token"], refreshToken: json["refresh_token"], user: json["user"] == null ? null : UserEntity.fromJson(json["user"]));

  Map<String, dynamic> toJson() => {"access_token": accessToken, "refresh_token": refreshToken, "user": user?.toJson()};
}
