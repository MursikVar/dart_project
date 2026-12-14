class CheckTwoFa {
  final bool is_2fa_enabled;
  final String two_fa_method;

  CheckTwoFa({required this.is_2fa_enabled, required this.two_fa_method});

  Map<String, dynamic> toJson() => {
    'two_fa_method': two_fa_method,
    'is_2fa_enabled': is_2fa_enabled,
  };
}

class CheckTwoFaResponse {
  final bool is_2fa_enabled;
  final String? two_fa_method;

  CheckTwoFaResponse({
    required this.is_2fa_enabled,
    this.two_fa_method,
  });

  factory CheckTwoFaResponse.fromJson(Map<String, dynamic> json){
    return CheckTwoFaResponse(is_2fa_enabled: json['is_2fa_enabled'], two_fa_method: json['two_fa_method']);
  }
}
