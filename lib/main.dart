import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Seguidores'),
          backgroundColor: Colors.black,
        ),
        body: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: 10,
          separatorBuilder: (context, index) => Divider(),
          itemBuilder: (context, index) {
            final names = [
              'Juan Pérez',
              'Ana Gómez',
              'Carlos Ruiz',
              'Lucía Torres',
              'Miguel Ángel',
              'Sofía Martínez',
              'Pedro Sánchez',
              'Laura Fernández',
              'Diego Castro',
              'Valeria López',
            ];
            final followers = [120, 98, 75, 60, 55, 50, 45, 40, 35, 30];
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.grey[300],
                radius: 30,
                child: Text(
                  names[index][0],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                    color: Colors.black,
                  ),
                ),
              ),
              title: Text(
                names[index],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              subtitle: Text('Seguido por ${followers[index]} personas'),
              trailing: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text('Seguir'),
              ),
            );
          },
        ),
      ),
    );
  }
}
