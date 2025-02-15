import 'package:cogninue/features/authentication/presentation/views/widgets/select_language_view_body.dart';
import 'package:flutter/material.dart';

class SelectLanguageView extends StatelessWidget {
  const SelectLanguageView({super.key});
   static const String id = '/select_language';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body : 
      SelectLanguageViewBody()
    );
  }
}