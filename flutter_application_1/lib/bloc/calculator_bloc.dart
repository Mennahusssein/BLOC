import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'calculator_event.dart';
part 'calculator_state.dart';

class CalculatorBloc extends Bloc<CalculatorEvent, CalculatorState> {
  CalculatorBloc() : super(CalculatorInitial()) {
    on<AddEvent>((event, emit) {
      final result = event.a + event.b;
      emit(CalculatorResult(result));
    });
    on<SubtractEvent>((event, emit) {
      final result = event.a - event.b;
      emit(CalculatorResult(result));
    });
  }
}
