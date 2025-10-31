import 'package:flutter/material.dart';
import 'package:flutter_application_1/bloc/calculator_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CalculatorBloc(),
      child: MaterialApp(
        home: Scaffold(
          appBar: AppBar(title: Text('Calculator')),
          body: CalculatorScreen(),
        ),
      ),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CalculatorBloc, CalculatorState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Text(
                    "Num1",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: num1Controller,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(border: OutlineInputBorder()),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 15),

              Row(
                children: [
                  Text(
                    "Num2",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: num2Controller,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(border: OutlineInputBorder()),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      final a = int.tryParse(num1Controller.text) ?? 0;
                      final b = int.tryParse(num2Controller.text) ?? 0;

                      context.read<CalculatorBloc>().add(AddEvent(a, b));
                    },
                    child: Text("Add"),
                  ),

                  ElevatedButton(
                    onPressed: () {
                      final a = int.tryParse(num1Controller.text) ?? 0;
                      final b = int.tryParse(num2Controller.text) ?? 0;

                      context.read<CalculatorBloc>().add(SubtractEvent(a, b));
                    },
                    child: Text("Subtract"),
                  ),
                ],
              ),

              SizedBox(height: 30),

              if (state is CalculatorResult)
                Text(
                  "Result: ${state.result}",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                )
              else
                Text(
                  "Enter numbers and press Add or Subtract",
                  style: TextStyle(fontSize: 16),
                ),
            ],
          ),
        );
      },
    );
  }
}
