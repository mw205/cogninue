import 'package:cogninue/features/authentication/presentation/views/widgets/confirmation_code_body.dart';
import 'package:flutter/material.dart';

class ConfirmationCodeView extends StatelessWidget {
  const ConfirmationCodeView({super.key});
  static const String id = "/confirmation_code";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ConfirmationCodeBody(),
    );
  }
}