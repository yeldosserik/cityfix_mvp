import 'package:flutter/material.dart';
import '../../services/mock_data.dart';
import '../../widgets/ticket_card.dart';
import 'ticket_detail_screen.dart';

class MyTicketsScreen extends StatelessWidget {
  const MyTicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // В реальном приложении здесь будет ID текущего пользователя
    final userTickets = MockDataService.getUserTickets('U-001');

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Мои заявки'),
            Text(
              '${userTickets.length} заявок',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
      body: userTickets.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('📝', style: TextStyle(fontSize: 80)),
                  const SizedBox(height: 16),
                  Text(
                    'У вас пока нет заявок',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.grey[600],
                        ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: userTickets.length,
              itemBuilder: (context, index) {
                final ticket = userTickets[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TicketCard(
                    ticket: ticket,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              TicketDetailScreen(ticket: ticket),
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
