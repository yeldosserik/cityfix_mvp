import 'package:flutter/material.dart';
import '../../services/mock_data.dart';
import '../../widgets/ticket_marker.dart';
import '../tickets/ticket_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tickets = MockDataService.getTickets();

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Главная'),
            Text(
              'Карта проблем в вашем районе',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () {
              Navigator.pushNamed(context, '/my-tickets');
            },
            tooltip: 'Мои заявки',
          ),
        ],
      ),
      body: Stack(
        children: [
          // Map placeholder
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  'https://images.unsplash.com/photo-1590393820812-8a2ed3ece96f?w=1080',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Markers overlay
          ...tickets.take(4).toList().asMap().entries.map((entry) {
            final index = entry.key;
            final ticket = entry.value;
            return Positioned(
              left: MediaQuery.of(context).size.width * (0.3 + index * 0.15),
              top: MediaQuery.of(context).size.height * (0.3 + index * 0.1),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TicketDetailScreen(ticket: ticket),
                    ),
                  );
                },
                child: TicketMarker(category: ticket.category),
              ),
            );
          }).toList(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(context, '/report');
        },
        icon: const Icon(Icons.add),
        label: const Text('Сообщить о проблеме'),
      ),
    );
  }
}
