import 'dart:isolate';

import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            Image(image: AssetImage('assets/gif/ball.gif')),
            ElevatedButton(
              onPressed: () async {
                double result = await complexTask1();
                debugPrint("total is $result");
              },
              child: const Text("Task 1"),
            ),
            ElevatedButton(
              onPressed: () async {
                final receivePort = ReceivePort();
                await Isolate.spawn(complexTask2, receivePort.sendPort);
                receivePort.listen((total) {
                  debugPrint("result 2 is $total");
                });
              },
              child: const Text("Task 2"),
            ),
            ElevatedButton(
              onPressed: () async {
                // final receiverPort = ReceivePort();
                // await Isolate.spawn(complexTask3, receiverPort.sendPort);
                // receiverPort.listen((result) {
                //   debugPrint("result 3 is $result");
                // });

                double result = await Isolate.run(complexTask4);

                debugPrint('result is $result');
              },
              child: const Text("Task 3"),
            ),
          ],
        ),
      ),
    );
  }

  Future<double> complexTask1() async {
    double total = 0;
    for (var i = 0; i < 1000000000; i++) {
      total = total + i;
    }
    return total;
  }
}

complexTask2(SendPort sendPort) {
  double total = 0;
  for (var i = 0; i < 100000000000; i++) {
    total = total + i;
  }
  sendPort.send(total);
}

complexTask3(SendPort sendPort) {
  double total = 0;
  for (var i = 0; i < 1000000000; i++) {
    total = total + i;
  }
  sendPort.send(total);
}

double complexTask4() {
  double total = 0;
  for (var i = 0; i < 1000000000; i++) {
    total = total + i;
  }

  return total;
}
