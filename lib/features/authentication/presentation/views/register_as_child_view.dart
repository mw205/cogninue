import 'package:cogninue/features/authentication/presentation/views/widgets/register_as_child_view_body.dart';
import 'package:flutter/material.dart';

class RegisterAsChildView extends StatelessWidget {
  const RegisterAsChildView({super.key});
  static const String id = "/register_as_child";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RegisterAsChildViewBody(),
    );
  }
}
