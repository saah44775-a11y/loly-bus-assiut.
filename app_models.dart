enum UserRole { parent, driver, supervisor, manager }

extension UserRoleExt on UserRole {
  String get arabicName {
    switch (this) {
      case UserRole.parent:
        return 'ولي الأمر';
      case UserRole.driver:
        return 'السائق';
      case UserRole.supervisor:
        return 'المشرف';
      case UserRole.manager:
        return 'المدير';
    }
  }
}

class ManagedAccount {
  final String id;
  String fullName;
  final UserRole role;
  String username;
  String password;
  String busLine;
  String phone;
  bool isSuspended;
  DateTime? subscriptionExpiry;
  DateTime passwordUpdatedAt;

  /// كود التفعيل الشهري الخاص بولي الأمر والذي يحدده/يعطيه المدير كل شهر
  String monthlyActivationCode;

  /// تاريخ آخر تفعيل بكود شهري
  DateTime? lastCodeActivatedAt;

  ManagedAccount({
    required this.id,
    required this.fullName,
    required this.role,
    required this.username,
    required this.password,
    required this.busLine,
    required this.phone,
    this.isSuspended = false,
    this.subscriptionExpiry,
    this.monthlyActivationCode = '',
    this.lastCodeActivatedAt,
    DateTime? passwordUpdatedAt,
  }) : passwordUpdatedAt = passwordUpdatedAt ?? DateTime.now();

  bool get isSubscriptionExpired {
    if (role != UserRole.parent || subscriptionExpiry == null) return false;
    return DateTime.now().isAfter(subscriptionExpiry!);
  }

  int get remainingDays {
    if (role != UserRole.parent || subscriptionExpiry == null) return 0;
    final diff = subscriptionExpiry!.difference(DateTime.now()).inDays;
    return diff < 0 ? 0 : diff;
  }
}

class EmergencyAlert {
  final String id;
  final String senderName;
  final String senderRole;
  final String busLine;
  final String locationUrl;
  final String note;
  final DateTime createdAt;

  EmergencyAlert({
    required this.id,
    required this.senderName,
    required this.senderRole,
    required this.busLine,
    required this.locationUrl,
    required this.note,
    required this.createdAt,
  });
}
