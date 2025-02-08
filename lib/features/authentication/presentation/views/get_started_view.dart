import 'package:cogninue/features/authentication/presentation/views/widgets/get_started_view_body.dart';
import 'package:flutter/material.dart';

class GetStartedView extends StatelessWidget {
  const GetStartedView({super.key});
  static const String id = "/get_started";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetStartedViewBody(),
    );
  }
}
