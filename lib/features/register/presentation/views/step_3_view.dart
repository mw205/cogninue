import 'package:cogninue/features/register/presentation/views/widgets/step_3_body.dart';
import 'package:flutter/material.dart';

class Step3View extends StatelessWidget {
  const Step3View({super.key});
  static const String id = "/step_3";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Step3Body(),
    );
  }
}
