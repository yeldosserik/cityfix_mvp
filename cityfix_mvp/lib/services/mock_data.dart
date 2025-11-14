import '../models/ticket.dart';

class MockDataService {
  static final List<Ticket> mockTickets = [
    Ticket(
      id: 'T-001',
      userId: 'U-001',
      userName: 'Иван Петров',
      photo: 'https://images.unsplash.com/photo-1581578949510-fa7315c4c350?w=800',
      description: 'Большая яма на перекрестке, опасно для автомобилей',
      category: TicketCategory.pothole,
      confidence: 95,
      status: TicketStatus.pendingApproval,
      location: TicketLocation(
        lat: 55.7558,
        lng: 37.6173,
        address: 'ул. Тверская, 15',
      ),
      createdAt: DateTime.parse('2025-11-14T10:30:00'),
      statusHistory: [
        StatusHistoryEntry(
          status: TicketStatus.pendingApproval,
          date: DateTime.parse('2025-11-14T10:30:00'),
        ),
      ],
    ),
    Ticket(
      id: 'T-002',
      userId: 'U-002',
      userName: 'Мария Сидорова',
      photo: 'https://images.unsplash.com/photo-1530587191325-3db32d826c18?w=800',
      description: 'Куча мусора возле контейнерной площадки',
      category: TicketCategory.trash,
      confidence: 88,
      status: TicketStatus.inProgress,
      location: TicketLocation(
        lat: 55.7520,
        lng: 37.6156,
        address: 'ул. Пушкинская, 22',
      ),
      createdAt: DateTime.parse('2025-11-13T14:20:00'),
      statusHistory: [
        StatusHistoryEntry(
          status: TicketStatus.pendingApproval,
          date: DateTime.parse('2025-11-13T14:20:00'),
        ),
        StatusHistoryEntry(
          status: TicketStatus.inProgress,
          date: DateTime.parse('2025-11-13T16:00:00'),
        ),
      ],
    ),
    Ticket(
      id: 'T-003',
      userId: 'U-001',
      userName: 'Иван Петров',
      photo: 'https://images.unsplash.com/photo-1581578949510-fa7315c4c350?w=800',
      description: 'Глубокая яма на дороге',
      category: TicketCategory.pothole,
      confidence: 92,
      status: TicketStatus.resolved,
      location: TicketLocation(
        lat: 55.7540,
        lng: 37.6200,
        address: 'ул. Ленина, 8',
      ),
      createdAt: DateTime.parse('2025-11-10T09:15:00'),
      statusHistory: [
        StatusHistoryEntry(
          status: TicketStatus.pendingApproval,
          date: DateTime.parse('2025-11-10T09:15:00'),
        ),
        StatusHistoryEntry(
          status: TicketStatus.inProgress,
          date: DateTime.parse('2025-11-10T12:00:00'),
        ),
        StatusHistoryEntry(
          status: TicketStatus.resolved,
          date: DateTime.parse('2025-11-12T15:30:00'),
        ),
      ],
    ),
    Ticket(
      id: 'T-004',
      userId: 'U-003',
      userName: 'Алексей Иванов',
      photo: 'https://images.unsplash.com/photo-1611348524140-53c9a25263d6?w=800',
      description: 'Граффити на стене здания',
      category: TicketCategory.graffiti,
      confidence: 78,
      status: TicketStatus.pendingApproval,
      location: TicketLocation(
        lat: 55.7600,
        lng: 37.6100,
        address: 'ул. Арбат, 45',
      ),
      createdAt: DateTime.parse('2025-11-14T08:45:00'),
      statusHistory: [
        StatusHistoryEntry(
          status: TicketStatus.pendingApproval,
          date: DateTime.parse('2025-11-14T08:45:00'),
        ),
      ],
    ),
    Ticket(
      id: 'T-005',
      userId: 'U-004',
      userName: 'Ольга Смирнова',
      photo: 'https://images.unsplash.com/photo-1581578949510-fa7315c4c350?w=800',
      description: 'Разбитая дорога',
      category: TicketCategory.pothole,
      confidence: 89,
      status: TicketStatus.rejected,
      location: TicketLocation(
        lat: 55.7480,
        lng: 37.6250,
        address: 'ул. Садовая, 12',
      ),
      createdAt: DateTime.parse('2025-11-11T11:00:00'),
      statusHistory: [
        StatusHistoryEntry(
          status: TicketStatus.pendingApproval,
          date: DateTime.parse('2025-11-11T11:00:00'),
        ),
        StatusHistoryEntry(
          status: TicketStatus.rejected,
          date: DateTime.parse('2025-11-11T14:00:00'),
        ),
      ],
    ),
  ];

  static List<Ticket> getTickets() {
    return mockTickets;
  }

  static List<Ticket> getUserTickets(String userId) {
    return mockTickets.where((ticket) => ticket.userId == userId).toList();
  }

  static List<Ticket> getTicketsByStatus(TicketStatus status) {
    return mockTickets.where((ticket) => ticket.status == status).toList();
  }
}
