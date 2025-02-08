part of 'create_an_account_cubit.dart';

@freezed
class CreateAnAccountState with _$CreateAnAccountState {
  const factory CreateAnAccountState.initial() = _Initial;
  const factory CreateAnAccountState.userEnteredDataCorrectly() =
      UserEnteredDataCorrectly;
  const factory CreateAnAccountState.userEnteredDataIncorrectly() =
      UserEnteredDataIncorrectly;
}
