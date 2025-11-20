import 'package:flutter/material.dart';

class SliderExample extends StatefulWidget {
  const SliderExample({super.key});

  @override
  State<SliderExample> createState() => _SliderExampleState();
}

class _SliderExampleState extends State<SliderExample> {
  @override
  double _currentvalue = 20;
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text("${_currentvalue.toStringAsFixed(1)}"),
          Slider(                                    
            min: 0,
            max: 100,
            divisions: 10,
            label: _currentvalue.round().toString(),
            value: _currentvalue,
            onChanged: (double value) {
              setState(() {
                _currentvalue = value;
              });
            },
          ),
        ],
      ),
    );
  }
}
