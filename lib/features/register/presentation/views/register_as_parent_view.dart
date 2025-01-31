import 'package:cogninue/features/register/presentation/views/widgets/register_as_parent_body.dart';
import 'package:flutter/material.dart';

class RegisterAsParentView extends StatelessWidget {
  const RegisterAsParentView({super.key});
  static const String id = "/register_as_parent";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RegisterAsParentBody(),
    );
  }
}
