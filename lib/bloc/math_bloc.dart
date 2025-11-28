import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flut_bloc/event/math_event.dart';
import 'package:flut_bloc/state/math_state.dart';

class MathBloc extends Bloc<MathEvent, MathState> {
  
  int number = 1; 

  MathBloc() : super(MathStateInitial()) {
    on<EventTambah>(onTambah);
    on<EventKurang>(onKurang);
    on<EventKali>(onKali);
  }

  void onTambah(EventTambah event, Emitter<MathState> emit) {
    number = number + event.input; 
    emit(MathStateUpdate(number));
  }

  void onKurang(EventKurang event, Emitter<MathState> emit) {
    number = number - event.input; 
    emit(MathStateUpdate(number));
  }

  void onKali(EventKali event, Emitter<MathState> emit) {
    number = number * event.input; 
    emit(MathStateUpdate(number));
  }
}