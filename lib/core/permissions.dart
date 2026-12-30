/// Uygulamadaki yetki anahtarları. Aynı anahtarlar `roles` koleksiyonunda
/// tutulur ve firestore.rules içinde de denetlenir.
abstract final class Perm {
  static const moodsWrite = 'moods.write';
  static const tasksComplete = 'tasks.complete';
  static const tasksManage = 'tasks.manage';
  static const appointmentsRequest = 'appointments.request';
  static const appointmentsManage = 'appointments.manage';
  static const clientsRead = 'clients.read';
  static const sessionNotesManage = 'session_notes.manage';
  static const usersManage = 'users.manage';
  static const rolesManage = 'roles.manage';
  static const assignmentsManage = 'assignments.manage';
  static const exercisesManage = 'exercises.manage';
  static const auditRead = 'audit.read';
  static const globalStatsRead = 'stats.global.read';

  static const labels = <String, String>{
    moodsWrite: 'Duygu analizi ve günlük',
    tasksComplete: 'Kendi görevlerini tamamlama',
    tasksManage: 'Görev verme ve düzenleme',
    appointmentsRequest: 'Randevu isteme',
    appointmentsManage: 'Randevu yönetme',
    clientsRead: 'Kendi danışanlarını görme',
    sessionNotesManage: 'Seans notu tutma',
    usersManage: 'Kullanıcı yönetimi',
    rolesManage: 'Rol yönetimi',
    assignmentsManage: 'Danışman atama',
    exercisesManage: 'Egzersiz yönetimi',
    auditRead: 'İşlem kayıtlarını görme',
    globalStatsRead: 'Anonim istatistikleri görme',
  };
}

abstract final class RoleIds {
  static const client = 'client';
  static const counselor = 'counselor';
  static const admin = 'admin';
  static const observer = 'observer';
}
