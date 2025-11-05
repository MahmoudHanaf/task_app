import 'package:bloc/bloc.dart';
import 'package:task_app/app.dart';
import 'package:task_app/bloc_observer.dart';
import 'package:flutter/material.dart';
import 'package:task_app/core/network/cache_helper.dart';
import 'package:task_app/depdency_injection.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp();
  await CacheHelper.init();
  await di.init();
  Bloc.observer = MyBlocObserver();
  runApp(const MyApp());
}
