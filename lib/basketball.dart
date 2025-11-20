import 'package:flutter/material.dart';
import 'package:flutter_application_6/basketwidget.dart';
import 'package:flutter_application_6/providerbasket/providerbas.dart';
import 'package:provider/provider.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orangeAccent,
        title: const Text("BasketBall"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                child: Column(
                  children: [
                    const Text("Team A", style: TextStyle(fontSize: 30)),

                    Consumer<Providerbas>(
                      builder: (context, value, child) => 
                     Text(
                        "${value.counter}",
                        style: const TextStyle(fontSize: 50),
                      ),
                    ),
                    BasketWidget(
                      title: "Add 1 Point",
                      onPressed: () {
                       context.read<Providerbas>().AddPointProvider("Team A",1 );
                      },
                    ),
                    SizedBox(height: 10),
                    BasketWidget(
                      title: "Add 2 Points",
                      onPressed: () {
                        context.read<Providerbas>().AddPointProvider("Team A", 2);
                      },
                    ),
                    SizedBox(height: 10),

                    BasketWidget(
                      title: "Add 3 Points",
                      onPressed: () {
                         context.read<Providerbas>().AddPointProvider("Team A", 3);
                      },
                    ),
                  ],
                ),
              ),
              Container(
                height: 200,
                child: const VerticalDivider(color: Colors.grey, thickness: 2),
              ),
              Column(
                children: [
                  const Text("Team B", style: TextStyle(fontSize: 30)),
                  Consumer<Providerbas>(
                    builder: (context, value, child) => 
                    Text("${value.counter2}", style: const TextStyle(fontSize: 50))),

                  BasketWidget(
                    title: "Add 1 Point",
                    onPressed: () {
                      context.read<Providerbas>().AddPointProvider("Team B", 1);
                    },
                  ),
                  SizedBox(height: 10),

                  BasketWidget(
                    title: "Add 2 Points",
                    onPressed: () {
                      context.read<Providerbas>().AddPointProvider("Team B", 2);
                    },
                  ),
                  SizedBox(height: 10),

                  BasketWidget(
                    title: "Add 3 Points",
                    onPressed: () {
                   context.read<Providerbas>().AddPointProvider("Team B", 3);

                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              context.read<Providerbas>().reset();
            },
            child: Consumer(builder: (context, value, child) => Text("reset"),),
          ),
        ],
      ),
    );
    ;
  }
}
