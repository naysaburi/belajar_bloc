import 'package:belajar_bloc/bloc/calculator/calculator_bloc.dart';
import 'package:belajar_bloc/bloc/calculator/calculator_event.dart';
import 'package:belajar_bloc/bloc/calculator/calculator_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CalculatorPage extends StatelessWidget {
  CalculatorPage({super.key});

  final aController = TextEditingController();
  final bController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (_) => CalculatorBloc(),
      child: Scaffold(
        appBar: AppBar(title: Text('Kalkulator BLoC')),
        body: Padding(
            padding: EdgeInsets.all(16),
          child: BlocBuilder<CalculatorBloc, CalculatorState>(
              builder: (context, state) {
                return Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                            child: TextField(
                              controller: aController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(labelText: 'Angka1'),
                            ),
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: TextField(
                            controller: aController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(labelText: 'Angka1'),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 20),

                    Text(
                      'Hasil: ${state.result}',
                      style: TextStyle(fontSize: 24),
                    ),

                    SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            context.read<CalculatorBloc>().add(
                              AddEvent(
                                double.parse(aController.text),
                                double.parse(bController.text),
                              ),
                            );
                          },
                          child: Text('+'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            context.read<CalculatorBloc>().add(
                              SubtractEvent(
                                double.parse(aController.text),
                                double.parse(bController.text),
                              ),
                            );
                          },
                          child: Text('-'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            context.read<CalculatorBloc>().add(
                              MultiplyEvent(
                                double.parse(aController.text),
                                double.parse(bController.text),
                              ),
                            );
                          },
                          child: Text('×'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            context.read<CalculatorBloc>().add(
                              DivideEvent(
                                double.parse(aController.text),
                                double.parse(bController.text),
                              ),
                            );
                          },
                          child: Text('÷'),
                        ),
                      ],
                    ),
                    Spacer(),
                    ElevatedButton(onPressed: () {}, child: Text('Hama'))
                  ],
                );
              }
          ),
        ),
      ),
    );
  }
}
