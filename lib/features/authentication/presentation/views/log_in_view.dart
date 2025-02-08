import 'package:cogninue/features/authentication/presentation/views/widgets/log_in_body.dart';
import 'package:flutter/material.dart';

class LogInView extends StatelessWidget {
  const LogInView({super.key});
  static const String id = "/log_in";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: LogInBody(),
    );
  }
}
