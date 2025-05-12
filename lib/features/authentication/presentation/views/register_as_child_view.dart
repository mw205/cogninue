import 'package:cogninue/core/di/di.dart';
import 'package:cogninue/features/authentication/presentation/view_models/register_as_child_cubit/register_as_child_cubit.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/register_as_child_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repos/register_child_repository.dart';

class RegisterAsChildView extends StatelessWidget {
  const RegisterAsChildView({super.key});
  static const String id = "/register_as_child";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => RegisterAsChildCubit(
          serviceLocator.get<RegisterChildRepository>(),
        ),
        child: RegisterAsChildViewBody(),
      ),
    );
  }
}
