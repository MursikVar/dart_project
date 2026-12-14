import 'package:flutter/material.dart';
import 'package:test2/model/help_models/email_otp_screen_args.dart';

class EmailOtpScreen extends StatefulWidget {
  final EmailOtpScreenArgs args;
  const EmailOtpScreen({super.key, required this.args});

  @override
  State<EmailOtpScreen> createState() => _EmailOtpScreenState();
}

class _EmailOtpScreenState extends State<EmailOtpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/');
          },
          icon: Icon(Icons.exit_to_app),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'на вашу почту ${widget.args.email} был отправлен код, для подтверждения почты введите его',
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: _codeController,
                decoration: InputDecoration(
                  labelText: 'OTP - код',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                  ),
                ),
                autofocus: true,
              ),
              SizedBox(height: 20),
              Container(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading
                      ? null
                      : () async {
                          setState(() {
                            _isLoading = true;
                          });
                          final code = _codeController.text.trim();
                          final isValid = await widget.args.verificateCode(
                            code,
                          );
                          if (isValid) {
                            widget.args.onSucces();
                          } else {
                            widget.args.onFail?.call();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('пароли не совпадают')),
                            );
                          }
                          setState(() {
                            _isLoading = false;
                          });
                        },
                  child: _isLoading
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(),
                        )
                      : Text('Подтвердить код'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
