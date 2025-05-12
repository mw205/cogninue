import 'package:cogninue/core/di/di.dart';
import 'package:cogninue/features/authentication/data/repos/login_repository.dart';
import 'package:cogninue/features/authentication/presentation/view_models/code_verification_cubit/code_verification_cubit.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/confirmation_code_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ConfirmationCodeView extends StatelessWidget {
  const ConfirmationCodeView({super.key});
  static const String id = "/confirmation_code";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => CodeVerificationCubit(
          serviceLocator.get<LoginRepository>(),
        ),
        child: ConfirmationCodeBody(),
      ),
    );
  }
}