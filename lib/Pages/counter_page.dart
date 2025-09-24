import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../counter_cubit.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> with WidgetsBindingObserver {
  final durationNotifier = ValueNotifier<Duration>(Duration.zero);
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    durationNotifier.dispose();
    super.dispose();
  }

  @override
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    debugPrint('AppLifecycleState: $state');
    if (state == AppLifecycleState.resumed) {
      // Recargar el valor guardado cuando la app vuelve a primer plano
      context.read<CounterCubit>().loadCounter();
      durationNotifier.value = const Duration(seconds: 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter')),
      body: BlocBuilder<CounterCubit, int>(
        builder: (context, count) {
          return Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: count.toDouble()),
              duration: durationNotifier.value,
              onEnd: () => durationNotifier.value = Duration.zero,
              builder:
                  (context, value, child) => Text(
                    value.truncate().toString(),
                    style: const TextStyle(fontSize: 52),
                  ),
            ),
          );
        },
      ),
      floatingActionButton: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          FloatingActionButton(
            child: const Icon(Icons.add),
            onPressed: () => context.read<CounterCubit>().increment(),
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            child: const Icon(Icons.remove),
            onPressed: () => context.read<CounterCubit>().decrement(),
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            child: const Icon(Icons.refresh),
            onPressed: () => context.read<CounterCubit>().reset(),
          ),
        ],
      ),
    );
  }
}
