import 'package:flutter/material.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Бронирование прицепа')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Прицеп PONTON 5 • 19 м³ • до 1200 кг'),
          const SizedBox(height: 8),
          const Text('Габариты: 6760×2040×2700 мм'),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/ar'),
            child: const Text('AR-просмотр 1:1 рядом с авто'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Ознакомиться с офертой'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Подписать и оплатить (СБП)'),
          ),
        ],
      ),
    );
  }
}
