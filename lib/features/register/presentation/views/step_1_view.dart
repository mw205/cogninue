import 'package:cogninue/features/register/presentation/views/widgets/step_1_body.dart';
import 'package:flutter/material.dart';

class Step1View extends StatelessWidget {
  const Step1View({super.key});
  static const String id = "/step_1";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Step1Body(),
    );
  }
}
