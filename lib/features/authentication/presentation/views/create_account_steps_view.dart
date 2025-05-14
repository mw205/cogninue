import 'package:cogninue/core/models/parent_model.dart';
import 'package:cogninue/core/utils/constants/app_strings.dart';
import 'package:cogninue/core/utils/helpers/local_storage_helper.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/create_account_step_view_body.dart';
import 'package:flutter/material.dart';

class CreateAccountStepsView extends StatefulWidget {
  static String id = '/create_account_steps';
  const CreateAccountStepsView({super.key});

  @override
  State<CreateAccountStepsView> createState() => _CreateAccountStepsViewState();
}

class _CreateAccountStepsViewState extends State<CreateAccountStepsView> {
  late String? email;
  @override
  void initState() {
    super.initState();
    ParentModel? parentModel = LocalStorageHelper.getData<ParentModel>(
        boxName: AppStrings.kParentBox, key: AppStrings.kParentDataKey);
    email = parentModel!.email;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: CreateAccountStepViewBody(
        email: email!,
      ),
    );
  }
}
