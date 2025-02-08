import 'package:cogninue/features/authentication/presentation/views/widgets/create_an_account_body.dart';
import 'package:flutter/material.dart';

class CreateAnAccountView extends StatelessWidget {
  const CreateAnAccountView({super.key});
  static const String id = "/create_an_account";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CreateAnAccountBody(),
    );
  }
}
