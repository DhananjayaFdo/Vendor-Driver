class OtpSend {
  String? message;
  String? otp;
  bool? success;

  OtpSend({
    this.message,
    this.otp,
    this.success,
  });

  OtpSend copyWith({
    String? message,
    String? otp,
    bool? success,
  }) => OtpSend(
    message: message ?? this.message,
    otp: otp ?? this.otp,
    success: success ?? this.success,
  );

  factory OtpSend.fromJson(Map<String, dynamic> json) => OtpSend(
    message: json["message"],
    otp: json["otp"],
    success: json["success"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "otp": otp,
    "success": success,
  };
}
