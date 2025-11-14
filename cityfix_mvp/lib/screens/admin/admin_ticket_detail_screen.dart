import 'package:flutter/material.dart';
import '../../models/ticket.dart';
import '../../widgets/status_badge.dart';

class AdminTicketDetailScreen extends StatefulWidget {
  final Ticket ticket;

  const AdminTicketDetailScreen({
    super.key,
    required this.ticket,
  });

  @override
  State<AdminTicketDetailScreen> createState() =>
      _AdminTicketDetailScreenState();
}

class _AdminTicketDetailScreenState extends State<AdminTicketDetailScreen> {
  late TicketCategory _selectedCategory;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.ticket.category;
  }

  void _handleApprove() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Заявка подтверждена и взята в работу'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.pop(context);
  }

  void _handleReject() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Заявка отклонена'),
        backgroundColor: Colors.red,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Заявка #${widget.ticket.id}'),
            Text(
              getCategoryLabel(widget.ticket.category),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Photo with YOLO overlay
            SizedBox(
              height: 400,
              width: double.infinity,
              child: Stack(
                children: [
                  Image.network(
                    widget.ticket.photo,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  // YOLO bounding box simulation
                  Center(
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.6,
                      height: 200,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.green, width: 3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          color: Colors.green,
                          child: Text(
                            '${getCategoryLabel(widget.ticket.category)} ${widget.ticket.confidence}%',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.grey[100],
              child: Row(
                children: [
                  const Icon(Icons.flash_on, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    'Обнаружено с помощью YOLO модели',
                    style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Current Status
                  _buildSection(
                    'Текущий статус',
                    StatusBadge(status: widget.ticket.status),
                  ),
                  const SizedBox(height: 24),

                  // ML Detection
                  _buildSectionTitle('Детекция ML модели'),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Категория (от модели)',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<TicketCategory>(
                            value: _selectedCategory,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              helperText: 'Изменить, если модель ошиблась',
                            ),
                            items: TicketCategory.values.map((category) {
                              return DropdownMenuItem(
                                value: category,
                                child: Text(
                                  '${getCategoryIcon(category)} ${getCategoryLabel(category)}',
                                ),
                              );
                            }).toList(),
                            onChanged: (value) {
                              if (value != null) {
                                setState(() => _selectedCategory = value);
                              }
                            },
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Уверенность модели',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: LinearProgressIndicator(
                                    value: widget.ticket.confidence / 100,
                                    minHeight: 12,
                                    backgroundColor: Colors.grey[200],
                                    color: Colors.green,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                '${widget.ticket.confidence}%',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // User Information
                  _buildSectionTitle('Информация от пользователя'),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildInfoRow('Пользователь', widget.ticket.userName),
                          const Divider(height: 24),
                          _buildInfoRow('Описание', widget.ticket.description),
                          const Divider(height: 24),
                          _buildInfoRow(
                            'Дата создания',
                            '${widget.ticket.createdAt.day}.${widget.ticket.createdAt.month}.${widget.ticket.createdAt.year}',
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Location
                  _buildSectionTitle('Местоположение'),
                  const SizedBox(height: 12),
                  Card(
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 200,
                          child: Stack(
                            children: [
                              Image.network(
                                'https://images.unsplash.com/photo-1590393820812-8a2ed3ece96f?w=1080',
                                width: double.infinity,
                                height: double.infinity,
                                fit: BoxFit.cover,
                              ),
                              const Center(
                                child: Icon(
                                  Icons.location_on,
                                  size: 48,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              const Icon(Icons.location_on, size: 20),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(widget.ticket.location.address),
                                    Text(
                                      '${widget.ticket.location.lat.toStringAsFixed(4)}, ${widget.ticket.location.lng.toStringAsFixed(4)}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Actions (only for pending tickets)
                  if (widget.ticket.status == TicketStatus.pendingApproval) ...[
                    _buildSectionTitle('Действия'),
                    const SizedBox(height: 12),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton.icon(
                                onPressed: _handleApprove,
                                icon: const Icon(Icons.check_circle),
                                label: const Text('Подтвердить заявку'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton.icon(
                                onPressed: _handleReject,
                                icon: const Icon(Icons.cancel),
                                label: const Text('Отклонить заявку'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'После подтверждения заявка перейдет в статус "В работе"',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(title),
        const SizedBox(height: 8),
        child,
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 4),
        Text(value),
      ],
    );
  }
}
