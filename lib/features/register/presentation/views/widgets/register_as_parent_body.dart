import 'package:cogninue/core/widgets/custom_app_bar_with_logo.dart';
import 'package:cogninue/features/register/presentation/views/widgets/register_as_parent_section.dart';
import 'package:cogninue/features/register/presentation/views/widgets/title1.dart';
import 'package:flutter/material.dart';

class RegisterAsParentBody extends StatelessWidget {
  const RegisterAsParentBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBarWithLogo(),
        Title1(),
        RegisterAsParentSection(),
      ],
    );
  }
}
