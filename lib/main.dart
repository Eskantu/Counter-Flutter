import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_android_widget_example/counter_cubit.dart';
import 'Pages/counter_page.dart';

void main() {
  runApp(BlocProvider(create: (_) => CounterCubit(), child: CounterApp()));
}

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(create: (_) => CounterCubit(), child: CounterPage()),
    );
  }
}
