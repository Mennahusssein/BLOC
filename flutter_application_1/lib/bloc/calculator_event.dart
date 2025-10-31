part of 'calculator_bloc.dart';

@immutable
abstract class CalculatorEvent {}

class AddEvent extends CalculatorEvent {
  final int a;
  final int b;

  AddEvent(this.a, this.b);
}

class SubtractEvent extends CalculatorEvent {
  final int a;
  final int b;
  SubtractEvent(this.a, this.b);
}
