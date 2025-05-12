import 'package:cogninue/cogninue_app.dart';
import 'package:cogninue/core/di/di.dart';
import 'package:cogninue/core/utils/helpers/local_storage_helper.dart';
import 'package:cogninue/core/utils/simple_observer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorageHelper.initLocalStorage();
  initServiceLocators();

  Bloc.observer = SimpleObserver();
  runApp(const CogninueApp());
}
