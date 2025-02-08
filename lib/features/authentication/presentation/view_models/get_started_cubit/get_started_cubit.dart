import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_started_state.dart';
part 'get_started_cubit.freezed.dart';

class GetStartedCubit extends Cubit<GetStartedState> {
  GetStartedCubit() : super(GetStartedState.initial());

  void parentChosen() => emit(GetStartedState.parentChosen());
  void choiceRemoved() => emit(GetStartedState.initial());
}
