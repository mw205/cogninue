import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'child_details_cubit.freezed.dart';
part 'child_details_state.dart';

class ChildDetailsCubit extends Cubit<ChildDetailsState> {
  ChildDetailsCubit() : super(ChildDetailsState.initial());

  void fetchDetails() {}

  void deleteChild(int id) {
    print("child Deleted");
  }
}
