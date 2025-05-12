import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_child_step_cubit.freezed.dart';
part 'add_child_step_state.dart';

class AddChildStepCubit extends Cubit<AddChildStepState> {
  AddChildStepCubit() : super(AddChildStepState.initial());
}
