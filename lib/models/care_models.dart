import 'parse.dart';

class CareTask {
  const CareTask({
    required this.id,
    required this.clientId,
    required this.clientName,
    required this.counselorId,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.isDone,
    this.exerciseId,
  });

  final String id;
  final String clientId;
  final String clientName;
  final String counselorId;
  final String title;
  final String description;
  final DateTime dueDate;
  final bool isDone;
  final String? exerciseId;

  factory CareTask.fromMap(String id, Map<String, dynamic> m) => CareTask(
    id: id,
    clientId: m['clientId'] as String? ?? '',
    clientName: m['clientName'] as String? ?? '',
    counselorId: m['counselorId'] as String? ?? '',
    title: m['title'] as String? ?? '',
    description: m['description'] as String? ?? '',
    dueDate: parseDate(m['dueDate']),
    isDone: m['isDone'] as bool? ?? false,
    exerciseId: m['exerciseId'] as String?,
  );
}

enum AppointmentStatus {
  requested('İstek gönderildi'),
  planned('Planlandı'),
  done('Tamamlandı'),
  cancelled('İptal edildi');

  const AppointmentStatus(this.label);
  final String label;

  static AppointmentStatus parse(String? v) => values.firstWhere(
    (s) => s.name == v,
    orElse: () => AppointmentStatus.requested,
  );
}

class Appointment {
  const Appointment({
    required this.id,
    required this.clientId,
    required this.clientName,
    required this.counselorId,
    required this.counselorName,
    required this.startsAt,
    required this.status,
    required this.note,
  });

  final String id;
  final String clientId;
  final String clientName;
  final String counselorId;
  final String counselorName;
  final DateTime startsAt;
  final AppointmentStatus status;
  final String note;

  bool get isOpen =>
      status == AppointmentStatus.requested ||
      status == AppointmentStatus.planned;

  factory Appointment.fromMap(String id, Map<String, dynamic> m) => Appointment(
    id: id,
    clientId: m['clientId'] as String? ?? '',
    clientName: m['clientName'] as String? ?? '',
    counselorId: m['counselorId'] as String? ?? '',
    counselorName: m['counselorName'] as String? ?? '',
    startsAt: parseDate(m['startsAt']),
    status: AppointmentStatus.parse(m['status'] as String?),
    note: m['note'] as String? ?? '',
  );
}

class SessionNote {
  const SessionNote({
    required this.id,
    required this.content,
    required this.createdAt,
  });

  final String id;
  final String content;
  final DateTime createdAt;

  factory SessionNote.fromMap(String id, Map<String, dynamic> m) => SessionNote(
    id: id,
    content: m['content'] as String? ?? '',
    createdAt: parseDate(m['createdAt']),
  );
}

class Exercise {
  const Exercise({
    required this.id,
    required this.title,
    required this.description,
    required this.minutes,
  });

  final String id;
  final String title;
  final String description;
  final int minutes;

  factory Exercise.fromMap(String id, Map<String, dynamic> m) => Exercise(
    id: id,
    title: m['title'] as String? ?? '',
    description: m['description'] as String? ?? '',
    minutes: m['minutes'] as int? ?? 5,
  );
}

class AppNotification {
  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.isRead,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String body;
  final bool isRead;
  final DateTime createdAt;

  factory AppNotification.fromMap(String id, Map<String, dynamic> m) =>
      AppNotification(
        id: id,
        title: m['title'] as String? ?? '',
        body: m['body'] as String? ?? '',
        isRead: m['isRead'] as bool? ?? false,
        createdAt: parseDate(m['createdAt']),
      );
}
