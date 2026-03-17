import 'package:flutter/material.dart';

class TapSwipeExample extends StatefulWidget {
  const TapSwipeExample({super.key});

  @override
  State<TapSwipeExample> createState() => _TapSwipeExampleState();
}

class _TapSwipeExampleState extends State<TapSwipeExample> {

  List<String> items =
      List.generate(5, (index) => "Elemento ${index + 1}");

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Tap y Swipe ejercicio"),
      ),

      body: ListView.builder(
        itemCount: items.length,

        itemBuilder: (context, index) {

          final item = items[index];

          return Dismissible(
            key: Key(item),

            background: Container(
              color: Colors.red,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: const Icon(
                Icons.delete,
                color: Colors.white,
              ),
            ),

            onDismissed: (direction) {

              setState(() {
                items.removeAt(index);
              });

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("$item eliminado"),
                ),
              );
            },

            child: ListTile(

              title: Text(item),

              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Tocaste $item"),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}