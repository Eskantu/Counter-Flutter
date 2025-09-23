import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_android_widget_example/storage/shared_preferences_storage.dart';
// import 'storage/shared_preferences_storage.dart';

class CounterCubit extends Cubit<int> {
  CounterCubit() : super(0) {
    loadCounter();
  }

  /// Cargar el valor guardado al iniciar
  Future<void> loadCounter() async {
    final savedValue = await SharedPreferencesStorage.getValue('counter');
    if (savedValue != null) {
      emit(savedValue);
    }
  }

  void increment() {
    final newValue = state + 1;
    SharedPreferencesStorage.setValue('counter', newValue);
    emit(newValue);
  }

  void decrement() {
    final newValue = state - 1;
    SharedPreferencesStorage.setValue('counter', newValue);
    emit(newValue);
  }

  void reset() {
    emit(0);
    SharedPreferencesStorage.setValue('counter', 0);
  }
}
