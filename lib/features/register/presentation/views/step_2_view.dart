import 'package:cogninue/features/register/presentation/views/widgets/step_2_body.dart';
import 'package:flutter/material.dart';

class Step2View extends StatelessWidget {
  const Step2View({super.key});
  static const String id = "/step_2";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Step2Body(),
    );
  }
}