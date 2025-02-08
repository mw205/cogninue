import 'package:cogninue/features/authentication/presentation/view_models/create_account_steps_cubit/create_account_steps_cubit.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/create_account_step_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateAccountStepsView extends StatefulWidget {
  static String id = '/create_account_steps';
  const CreateAccountStepsView({super.key});

  @override
  State<CreateAccountStepsView> createState() => _CreateAccountStepsViewState();
}

class _CreateAccountStepsViewState extends State<CreateAccountStepsView> {
  late CreateAccountStepsCubit createAccountStepsCubit;

  @override
  void initState() {
    super.initState();
    createAccountStepsCubit = BlocProvider.of<CreateAccountStepsCubit>(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: CreateAccountStepViewBody(),
    );
  }
}
