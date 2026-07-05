import 'package:flutter/material.dart';
import 'package:flutter_providers/counter_provider.dart';
import 'package:provider/provider.dart';

class Homescreen extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();

  Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Consumer<NameProvider>(
            builder: (context, NameProvider, child) {
              return Text("${NameProvider.name}");
            },
          ),
        ),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 300,
            child: Consumer<NameProvider>(
              builder: (context, NameProvider, child) {
                return TextField(
                  controller: nameController,
                  
                  decoration: InputDecoration(
                    labelText: "Enter your name",
                    border: OutlineInputBorder(),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 100),
          ElevatedButton(
            onPressed: () {
              context.read<NameProvider>().updateName(nameController.text);
            },
            child: Text("Update"),
          ),
          SizedBox(height: 100),
          Center(
            child: Selector<CounterProvider, int>(
              selector: (context, CounterProvider)=> CounterProvider.counter,
              builder: (context, counter, child) {
                return Text(
                  "${counter}",
                  style: TextStyle(fontSize: 25),
                );
              },
            ),
          ),
          SizedBox(height: 50),
          Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  context.read<CounterProvider>().incrementCounter();
                },
                child: Text("Increment"),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  context.read<CounterProvider>().decrementCounter();
                },
                child: Text("Decrement"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
