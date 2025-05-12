import 'package:cogninue/features/authentication/presentation/views/widgets/create_account_step_view_body.dart';
import 'package:flutter/material.dart';

class CreateAccountStepsView extends StatefulWidget {
  static String id = '/create_account_steps';
  const CreateAccountStepsView({super.key});

  @override
  State<CreateAccountStepsView> createState() => _CreateAccountStepsViewState();
}

class _CreateAccountStepsViewState extends State<CreateAccountStepsView> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: CreateAccountStepViewBody(),
    );
  }
}
