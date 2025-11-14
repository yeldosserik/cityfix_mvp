import 'package:flutter/material.dart';
import '../../models/ticket.dart';
import '../../services/mock_data.dart';
import '../../widgets/status_badge.dart';
import 'admin_ticket_detail_screen.dart';

class AdminTicketListScreen extends StatefulWidget {
  const AdminTicketListScreen({super.key});

  @override
  State<AdminTicketListScreen> createState() => _AdminTicketListScreenState();
}

class _AdminTicketListScreenState extends State<AdminTicketListScreen> {
  TicketStatus? _statusFilter = TicketStatus.pendingApproval;
  TicketCategory? _categoryFilter;

  List<Ticket> get filteredTickets {
    var tickets = MockDataService.getTickets();

    if (_statusFilter != null) {
      tickets = tickets.where((t) => t.status == _statusFilter).toList();
    }

    if (_categoryFilter != null) {
      tickets = tickets.where((t) => t.category == _categoryFilter).toList();
    }

    return tickets;
  }

  @override
  Widget build(BuildContext context) {
    final tickets = filteredTickets;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Все заявки'),
            Text(
              '${tickets.length} заявок',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Filters
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[100],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.filter_list, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Фильтры:',
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<TicketStatus?>(
                        value: _statusFilter,
                        decoration: const InputDecoration(
                          labelText: 'Статус',
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                        items: [
                          const DropdownMenuItem(
                            value: null,
                            child: Text('Все статусы'),
                          ),
                          ...TicketStatus.values.map((status) {
                            return DropdownMenuItem(
                              value: status,
                              child: Text(
                                '${getStatusIcon(status)} ${getStatusLabel(status)}',
                              ),
                            );
                          }).toList(),
                        ],
                        onChanged: (value) {
                          setState(() => _statusFilter = value);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<TicketCategory?>(
                        value: _categoryFilter,
                        decoration: const InputDecoration(
                          labelText: 'Категория',
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                        items: [
                          const DropdownMenuItem(
                            value: null,
                            child: Text('Все категории'),
                          ),
                          ...TicketCategory.values.map((category) {
                            return DropdownMenuItem(
                              value: category,
                              child: Text(
                                '${getCategoryIcon(category)} ${getCategoryLabel(category)}',
                              ),
                            );
                          }).toList(),
                        ],
                        onChanged: (value) {
                          setState(() => _categoryFilter = value);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Tickets List
          Expanded(
            child: tickets.isEmpty
                ? Center(
                    child: Text(
                      'Заявок не найдено',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: tickets.length,
                    itemBuilder: (context, index) {
                      final ticket = tickets[index];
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
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '#${ticket.id}',
                                            style: const TextStyle(
                                              fontFamily: 'monospace',
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            getCategoryLabel(ticket.category),
                                            style: const TextStyle(fontSize: 12),
                                          ),
                                        ],
                                      ),
                                    ),
                                    StatusBadge(status: ticket.status),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                // Confidence bar
                                Row(
                                  children: [
                                    Expanded(
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(4),
                                        child: LinearProgressIndicator(
                                          value: ticket.confidence / 100,
                                          minHeight: 8,
                                          backgroundColor: Colors.grey[200],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      '${ticket.confidence}%',
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(Icons.location_on,
                                        size: 14, color: Colors.grey[600]),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        ticket.location.address,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
