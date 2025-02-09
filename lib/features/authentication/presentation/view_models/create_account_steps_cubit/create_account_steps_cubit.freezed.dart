// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_account_steps_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CreateAccountStepsState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(int activeStep) stepChanged,
    required TResult Function(File photo) photoCaptured,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(int activeStep)? stepChanged,
    TResult? Function(File photo)? photoCaptured,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(int activeStep)? stepChanged,
    TResult Function(File photo)? photoCaptured,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(StepChanged value) stepChanged,
    required TResult Function(PhotoCaptured value) photoCaptured,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(StepChanged value)? stepChanged,
    TResult? Function(PhotoCaptured value)? photoCaptured,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(StepChanged value)? stepChanged,
    TResult Function(PhotoCaptured value)? photoCaptured,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateAccountStepsStateCopyWith<$Res> {
  factory $CreateAccountStepsStateCopyWith(CreateAccountStepsState value,
          $Res Function(CreateAccountStepsState) then) =
      _$CreateAccountStepsStateCopyWithImpl<$Res, CreateAccountStepsState>;
}

/// @nodoc
class _$CreateAccountStepsStateCopyWithImpl<$Res,
        $Val extends CreateAccountStepsState>
    implements $CreateAccountStepsStateCopyWith<$Res> {
  _$CreateAccountStepsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateAccountStepsState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$CreateAccountStepsStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateAccountStepsState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'CreateAccountStepsState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(int activeStep) stepChanged,
    required TResult Function(File photo) photoCaptured,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(int activeStep)? stepChanged,
    TResult? Function(File photo)? photoCaptured,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(int activeStep)? stepChanged,
    TResult Function(File photo)? photoCaptured,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(StepChanged value) stepChanged,
    required TResult Function(PhotoCaptured value) photoCaptured,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(StepChanged value)? stepChanged,
    TResult? Function(PhotoCaptured value)? photoCaptured,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(StepChanged value)? stepChanged,
    TResult Function(PhotoCaptured value)? photoCaptured,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements CreateAccountStepsState {
  const factory _Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$StepChangedImplCopyWith<$Res> {
  factory _$$StepChangedImplCopyWith(
          _$StepChangedImpl value, $Res Function(_$StepChangedImpl) then) =
      __$$StepChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int activeStep});
}

/// @nodoc
class __$$StepChangedImplCopyWithImpl<$Res>
    extends _$CreateAccountStepsStateCopyWithImpl<$Res, _$StepChangedImpl>
    implements _$$StepChangedImplCopyWith<$Res> {
  __$$StepChangedImplCopyWithImpl(
      _$StepChangedImpl _value, $Res Function(_$StepChangedImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateAccountStepsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activeStep = null,
  }) {
    return _then(_$StepChangedImpl(
      activeStep: null == activeStep
          ? _value.activeStep
          : activeStep // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$StepChangedImpl implements StepChanged {
  const _$StepChangedImpl({required this.activeStep});

  @override
  final int activeStep;

  @override
  String toString() {
    return 'CreateAccountStepsState.stepChanged(activeStep: $activeStep)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StepChangedImpl &&
            (identical(other.activeStep, activeStep) ||
                other.activeStep == activeStep));
  }

  @override
  int get hashCode => Object.hash(runtimeType, activeStep);

  /// Create a copy of CreateAccountStepsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StepChangedImplCopyWith<_$StepChangedImpl> get copyWith =>
      __$$StepChangedImplCopyWithImpl<_$StepChangedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(int activeStep) stepChanged,
    required TResult Function(File photo) photoCaptured,
  }) {
    return stepChanged(activeStep);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(int activeStep)? stepChanged,
    TResult? Function(File photo)? photoCaptured,
  }) {
    return stepChanged?.call(activeStep);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(int activeStep)? stepChanged,
    TResult Function(File photo)? photoCaptured,
    required TResult orElse(),
  }) {
    if (stepChanged != null) {
      return stepChanged(activeStep);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(StepChanged value) stepChanged,
    required TResult Function(PhotoCaptured value) photoCaptured,
  }) {
    return stepChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(StepChanged value)? stepChanged,
    TResult? Function(PhotoCaptured value)? photoCaptured,
  }) {
    return stepChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(StepChanged value)? stepChanged,
    TResult Function(PhotoCaptured value)? photoCaptured,
    required TResult orElse(),
  }) {
    if (stepChanged != null) {
      return stepChanged(this);
    }
    return orElse();
  }
}

abstract class StepChanged implements CreateAccountStepsState {
  const factory StepChanged({required final int activeStep}) =
      _$StepChangedImpl;

  int get activeStep;

  /// Create a copy of CreateAccountStepsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StepChangedImplCopyWith<_$StepChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PhotoCapturedImplCopyWith<$Res> {
  factory _$$PhotoCapturedImplCopyWith(
          _$PhotoCapturedImpl value, $Res Function(_$PhotoCapturedImpl) then) =
      __$$PhotoCapturedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({File photo});
}

/// @nodoc
class __$$PhotoCapturedImplCopyWithImpl<$Res>
    extends _$CreateAccountStepsStateCopyWithImpl<$Res, _$PhotoCapturedImpl>
    implements _$$PhotoCapturedImplCopyWith<$Res> {
  __$$PhotoCapturedImplCopyWithImpl(
      _$PhotoCapturedImpl _value, $Res Function(_$PhotoCapturedImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateAccountStepsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? photo = null,
  }) {
    return _then(_$PhotoCapturedImpl(
      photo: null == photo
          ? _value.photo
          : photo // ignore: cast_nullable_to_non_nullable
              as File,
    ));
  }
}

/// @nodoc

class _$PhotoCapturedImpl implements PhotoCaptured {
  const _$PhotoCapturedImpl({required this.photo});

  @override
  final File photo;

  @override
  String toString() {
    return 'CreateAccountStepsState.photoCaptured(photo: $photo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PhotoCapturedImpl &&
            (identical(other.photo, photo) || other.photo == photo));
  }

  @override
  int get hashCode => Object.hash(runtimeType, photo);

  /// Create a copy of CreateAccountStepsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PhotoCapturedImplCopyWith<_$PhotoCapturedImpl> get copyWith =>
      __$$PhotoCapturedImplCopyWithImpl<_$PhotoCapturedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(int activeStep) stepChanged,
    required TResult Function(File photo) photoCaptured,
  }) {
    return photoCaptured(photo);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(int activeStep)? stepChanged,
    TResult? Function(File photo)? photoCaptured,
  }) {
    return photoCaptured?.call(photo);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(int activeStep)? stepChanged,
    TResult Function(File photo)? photoCaptured,
    required TResult orElse(),
  }) {
    if (photoCaptured != null) {
      return photoCaptured(photo);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(StepChanged value) stepChanged,
    required TResult Function(PhotoCaptured value) photoCaptured,
  }) {
    return photoCaptured(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(StepChanged value)? stepChanged,
    TResult? Function(PhotoCaptured value)? photoCaptured,
  }) {
    return photoCaptured?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(StepChanged value)? stepChanged,
    TResult Function(PhotoCaptured value)? photoCaptured,
    required TResult orElse(),
  }) {
    if (photoCaptured != null) {
      return photoCaptured(this);
    }
    return orElse();
  }
}

abstract class PhotoCaptured implements CreateAccountStepsState {
  const factory PhotoCaptured({required final File photo}) =
      _$PhotoCapturedImpl;

  File get photo;

  /// Create a copy of CreateAccountStepsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PhotoCapturedImplCopyWith<_$PhotoCapturedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
