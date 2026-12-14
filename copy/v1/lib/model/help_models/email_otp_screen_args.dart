import 'dart:ui';

class EmailOtpScreenArgs {
  final String email;
  final Future<bool> Function(String code) verificateCode;
  final VoidCallback  onSucces;
  final VoidCallback?  onFail;

  EmailOtpScreenArgs({required this.email, required this.verificateCode, required this.onSucces, this.onFail});
}