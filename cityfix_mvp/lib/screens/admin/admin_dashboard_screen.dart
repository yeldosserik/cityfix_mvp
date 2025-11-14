import 'package:flutter/material.dart';
import '../../models/ticket.dart';
import '../../services/mock_data.dart';
import '../../widgets/admin_stat_card.dart';
import 'admin_ticket_detail_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tickets = MockDataService.getTickets();
    final pendingTickets = tickets.where((t) => t.status == TicketStatus.pendingApproval).toList();
    final inProgressTickets = tickets.where((t) => t.status == TicketStatus.inProgress).toList();
    final resolvedTickets = tickets.where((t) => t.status == TicketStatus.resolved).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Панель управления'),
            Text(
              'Обзор всех заявок и статистика',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () {
              Navigator.pushNamed(context, '/admin-tickets');
            },
            tooltip: 'Все заявки',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats Grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.5,
              children: [
                AdminStatCard(
                  title: 'Всего заявок',
                  value: tickets.length.toString(),
                  icon: Icons.list_alt,
                  color: Colors.blue,
                ),
                AdminStatCard(
                  title: 'На рассмотрении',
                  value: pendingTickets.length.toString(),
                  icon: Icons.access_time,
                  color: Colors.orange,
                ),
                AdminStatCard(
                  title: 'В работе',
                  value: inProgressTickets.length.toString(),
                  icon: Icons.construction,
                  color: Colors.blue,
                ),
                AdminStatCard(
                  title: 'Решено',
                  value: resolvedTickets.length.toString(),
                  icon: Icons.check_circle,
                  color: Colors.green,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Map Preview
            Text(
              'Карта активных заявок',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                height: 200,
                child: Stack(
                  children: [
                    Image.network(
                      'https://images.unsplash.com/photo-1590393820812-8a2ed3ece96f?w=1080',
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    ...tickets.take(5).toList().asMap().entries.map((entry) {
                      final index = entry.key;
                      return Positioned(
                        left: MediaQuery.of(context).size.width * (0.2 + index * 0.15),
                        top: 50 + index * 20.0,
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: Center(
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Pending Approval List
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Заявки на рассмотрении',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/admin-tickets');
                  },
                  child: const Text('Показать все'),
                ),
              ],
            ),
            const SizedBox(height: 12),

            if (pendingTickets.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(48.0),
                  child: Center(
                    child: Column(
                      children: [
                        const Icon(
                          Icons.check_circle,
                          size: 48,
                          color: Colors.green,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Все заявки обработаны',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: Colors.grey[600],
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              ...pendingTickets.map((ticket) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              AdminTicketDetailScreen(ticket: ticket),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              ticket.photo,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      '#${ticket.id}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text('— ${getCategoryLabel(ticket.category)}'),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  ticket.location.address,
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.orange[100],
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        '${ticket.confidence}% уверенность',
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: Colors.orange[900],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
          ],
        ),
      ),
    );
  }
}
