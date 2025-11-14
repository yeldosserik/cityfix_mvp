import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  // ============================================
  // КОНФИГУРАЦИЯ
  // ============================================
  
  // 🔴 ЗАМЕНИТЕ НА ВАШЕ ЗНАЧЕНИЕ
  static const String baseUrl = 'http://192.168.1.109:8080';
  
  // Таймаут для запросов (в секундах)
  static const int timeoutSeconds = 30;
  
  // ============================================
  // АВТОРИЗАЦИЯ И АУТЕНТИФИКАЦИЯ
  // ============================================
  
  /// Регистрация нового пользователя
  /// POST: /auth/register
  /// Body: { "email": "...", "password": "...", "name": "..." }
  /// Response: { "token": "...", "user": {...} }
  static Future<Map<String, dynamic>> registerUser({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/auth/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
          'fullName': name,
          'phone' : '88888888',
          'city' : 'Almaty',
        }),
      ).timeout(const Duration(seconds: timeoutSeconds));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Ошибка регистрации: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка при регистрации: $e');
    }
  }

  /// Вход пользователя
  /// POST: /auth/login
  /// Body: { "email": "...", "password": "..." }
  /// Response: { "token": "...", "user": {...} }
  static Future<Map<String, dynamic>> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      ).timeout(const Duration(seconds: timeoutSeconds));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Ошибка входа: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка при входе: $e');
    }
  }

  /// Выход пользователя
  /// POST: /auth/logout
  /// Headers: Authorization: Bearer {token}
  static Future<void> logoutUser({required String token}) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/logout'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: timeoutSeconds));

      if (response.statusCode != 200) {
        throw Exception('Ошибка выхода: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка при выходе: $e');
    }
  }

  // ============================================
  // ЗАЯВКИ (TICKETS)
  // ============================================

  /// Получить все заявки
  /// GET: /tickets
  /// Headers: Authorization: Bearer {token}
  /// Query params: ?page=1&limit=20&status=open
  /// Response: { "tickets": [...], "total": 0, "page": 1 }
  static Future<Map<String, dynamic>> getTickets({
    required String token,
    int page = 1,
    int limit = 20,
    String? status,
  }) async {
    try {
      String url = '$baseUrl/tickets?page=$page&limit=$limit';
      if (status != null) {
        url += '&status=$status';
      }

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: timeoutSeconds));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Ошибка при получении заявок: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка при получении заявок: $e');
    }
  }

  /// Получить детали конкретной заявки
  /// GET: /tickets/{id}
  /// Headers: Authorization: Bearer {token}
  /// Response: { "id": "...", "title": "...", "description": "...", ... }
  static Future<Map<String, dynamic>> getTicketDetails({
    required String token,
    required String ticketId,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/tickets/$ticketId'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: timeoutSeconds));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Ошибка при получении заявки: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка при получении заявки: $e');
    }
  }

  /// Создать новую заявку
  /// POST: /tickets
  /// Headers: Authorization: Bearer {token}
  /// Body: { 
  ///   "title": "...", 
  ///   "description": "...", 
  ///   "category": "pothole", 
  ///   "latitude": 0.0,
  ///   "longitude": 0.0,
  ///   "photoUrl": "..." 
  /// }
  /// Response: { "id": "...", "status": "open", ... }
  static Future<Map<String, dynamic>> createTicket({
    required String token,
    required String title,
    required String description,
    required String category,
    required double latitude,
    required double longitude,
    String? photoUrl,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/tickets'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'title': title,
          'description': description,
          'category': category,
          'latitude': latitude,
          'longitude': longitude,
          'photoUrl': photoUrl,
        }),
      ).timeout(const Duration(seconds: timeoutSeconds));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Ошибка создания заявки: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка при создании заявки: $e');
    }
  }

  /// Обновить статус заявки
  /// PATCH: /tickets/{id}/status
  /// Headers: Authorization: Bearer {token}
  /// Body: { "status": "in_progress|closed|rejected" }
  /// Response: { "id": "...", "status": "...", ... }
  static Future<Map<String, dynamic>> updateTicketStatus({
    required String token,
    required String ticketId,
    required String newStatus,
  }) async {
    try {
      final response = await http.patch(
        Uri.parse('$baseUrl/tickets/$ticketId/status'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'status': newStatus,
        }),
      ).timeout(const Duration(seconds: timeoutSeconds));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Ошибка обновления статуса: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка при обновлении статуса: $e');
    }
  }

  /// Удалить заявку
  /// DELETE: /tickets/{id}
  /// Headers: Authorization: Bearer {token}
  static Future<void> deleteTicket({
    required String token,
    required String ticketId,
  }) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/tickets/$ticketId'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: timeoutSeconds));

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('Ошибка удаления заявки: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка при удалении заявки: $e');
    }
  }

  // ============================================
  // СТАТИСТИКА И АНАЛИТИКА
  // ============================================

  /// Получить статистику (для админ-панели)
  /// GET: /admin/statistics
  /// Headers: Authorization: Bearer {token}
  /// Response: { "totalTickets": 0, "openTickets": 0, "closedTickets": 0, ... }
  static Future<Map<String, dynamic>> getStatistics({
    required String token,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/admin/statistics'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: timeoutSeconds));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Ошибка при получении статистики: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка при получении статистики: $e');
    }
  }

  /// Получить список всех заявок (для админов)
  /// GET: /admin/tickets
  /// Headers: Authorization: Bearer {token}
  /// Query params: ?page=1&limit=50&status=all
  /// Response: { "tickets": [...], "total": 0 }
  static Future<Map<String, dynamic>> getAllTicketsAdmin({
    required String token,
    int page = 1,
    int limit = 50,
    String? status,
  }) async {
    try {
      String url = '$baseUrl/admin/tickets?page=$page&limit=$limit';
      if (status != null && status != 'all') {
        url += '&status=$status';
      }

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: timeoutSeconds));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Ошибка при получении заявок админом: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка при получении заявок админом: $e');
    }
  }

  /// Назначить исполнителя на заявку
  /// POST: /admin/tickets/{id}/assign
  /// Headers: Authorization: Bearer {token}
  /// Body: { "workerId": "...", "priority": "low|medium|high" }
  /// Response: { "id": "...", "assignedTo": "...", ... }
  static Future<Map<String, dynamic>> assignTicket({
    required String token,
    required String ticketId,
    required String workerId,
    required String priority,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/admin/tickets/$ticketId/assign'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'workerId': workerId,
          'priority': priority,
        }),
      ).timeout(const Duration(seconds: timeoutSeconds));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Ошибка назначения исполнителя: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка при назначении исполнителя: $e');
    }
  }

  // ============================================
  // ЗАГРУЗКА ФАЙЛОВ (ФОТО)
  // ============================================

  /// Загрузить фотографию заявки
  /// POST: /upload/ticket-photo
  /// Headers: Authorization: Bearer {token}
  /// Body: multipart/form-data с файлом
  /// Response: { "url": "https://..." }
  static Future<String> uploadTicketPhoto({
    required String token,
    required String filePath,
  }) async {
    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/upload/ticket-photo'),
      );

      request.headers.addAll({
        'Authorization': 'Bearer $token',
      });

      request.files.add(
        await http.MultipartFile.fromPath('file', filePath),
      );

      final response = await request.send().timeout(
        const Duration(seconds: 60), // Больше времени для загрузки файла
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = await response.stream.bytesToString();
        final json = jsonDecode(responseData);
        return json['url'];
      } else {
        throw Exception('Ошибка загрузки фото: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка при загрузке фото: $e');
    }
  }

  // ============================================
  // КОММЕНТАРИИ К ЗАЯВКАМ
  // ============================================

  /// Получить комментарии к заявке
  /// GET: /tickets/{id}/comments
  /// Headers: Authorization: Bearer {token}
  /// Response: { "comments": [...] }
  static Future<List<dynamic>> getTicketComments({
    required String token,
    required String ticketId,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/tickets/$ticketId/comments'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: timeoutSeconds));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['comments'] ?? [];
      } else {
        throw Exception('Ошибка при получении комментариев: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка при получении комментариев: $e');
    }
  }

  /// Добавить комментарий к заявке
  /// POST: /tickets/{id}/comments
  /// Headers: Authorization: Bearer {token}
  /// Body: { "text": "..." }
  /// Response: { "id": "...", "text": "...", "createdAt": "..." }
  static Future<Map<String, dynamic>> addCommentToTicket({
    required String token,
    required String ticketId,
    required String text,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/tickets/$ticketId/comments'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'text': text,
        }),
      ).timeout(const Duration(seconds: timeoutSeconds));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Ошибка добавления комментария: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка при добавлении комментария: $e');
    }
  }

  // ============================================
  // ПОИСК И ФИЛЬТРАЦИЯ
  // ============================================

  /// Поиск заявок по названию или описанию
  /// GET: /tickets/search
  /// Headers: Authorization: Bearer {token}
  /// Query params: ?q=pothole&category=pothole&status=open
  /// Response: { "tickets": [...] }
  static Future<List<dynamic>> searchTickets({
    required String token,
    required String query,
    String? category,
    String? status,
  }) async {
    try {
      String url = '$baseUrl/tickets/search?q=$query';
      if (category != null) {
        url += '&category=$category';
      }
      if (status != null) {
        url += '&status=$status';
      }

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: timeoutSeconds));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['tickets'] ?? [];
      } else {
        throw Exception('Ошибка поиска: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка при поиске: $e');
    }
  }

  /// Получить заявки в определённом радиусе (геолокация)
  /// GET: /tickets/nearby
  /// Headers: Authorization: Bearer {token}
  /// Query params: ?latitude=55.75&longitude=37.62&radius=1000
  /// Response: { "tickets": [...] }
  static Future<List<dynamic>> getNearbyTickets({
    required String token,
    required double latitude,
    required double longitude,
    double radius = 1000, // в метрах
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/tickets/nearby?latitude=$latitude&longitude=$longitude&radius=$radius'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: timeoutSeconds));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['tickets'] ?? [];
      } else {
        throw Exception('Ошибка при получении ближайших заявок: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка при получении ближайших заявок: $e');
    }
  }
}
