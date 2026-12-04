import 'dart:math';
import '../models/app_models.dart';

enum LoginStatus {
  success,
  invalidCredentials,
  accountSuspended,
  subscriptionExpired,
}

class LoginResult {
  final LoginStatus status;
  final ManagedAccount? account;
  final String message;

  const LoginResult({
    required this.status,
    this.account,
    required this.message,
  });
}

class AuthService {
  static String paymentGatewayBaseUrl =
      'https://accept.paymob.com/api/acceptance/iframes/850000?payment_token=DEMO_TOKEN';
  static String emergencyHotline = '122';
  static String managerSupportPhone = '+201000000000';

  static final List<ManagedAccount> _accounts = [
    ManagedAccount(
      id: 'mgr_01',
      fullName: 'مدير نظام لولي باص',
      role: UserRole.manager,
      username: 'admin_loly',
      password: r'Admin@2026',
      busLine: 'جميع خطوط أسيوط',
      phone: '+201000000000',
    ),
    ManagedAccount(
      id: 'par_01',
      fullName: 'أحمد محمود (ولي أمر)',
      role: UserRole.parent,
      username: 'parent_01',
      password: r'Par@303',
      busLine: 'خط أسيوط - الجامعة',
      phone: '+201011111111',
      monthlyActivationCode: 'LOLY-DEC-101',
      subscriptionExpiry: DateTime.now().add(const Duration(days: 22)),
    ),
    ManagedAccount(
      id: 'par_02',
      fullName: 'محمود السيد (ولي أمر)',
      role: UserRole.parent,
      username: 'parent_02',
      password: r'Par@404',
      busLine: 'خط أسيوط - الوليدية',
      phone: '+201055555555',
      monthlyActivationCode: 'LOLY-DEC-102',
      subscriptionExpiry: DateTime.now().add(const Duration(days: 18)),
    ),
    ManagedAccount(
      id: 'par_03',
      fullName: 'محمد طارق (ولي أمر - منتهي)',
      role: UserRole.parent,
      username: 'parent_expired',
      password: r'Par@999',
      busLine: 'خط أسيوط - الجامعة',
      phone: '+201044444444',
      monthlyActivationCode: 'LOLY-DEC-103',
      subscriptionExpiry: DateTime.now().subtract(const Duration(days: 2)),
    ),
    ManagedAccount(
      id: 'drv_01',
      fullName: 'كابتن حسن علي (سائق)',
      role: UserRole.driver,
      username: 'driver_01',
      password: r'Drv@101',
      busLine: 'خط أسيوط - الجامعة',
      phone: '+201022222222',
    ),
    ManagedAccount(
      id: 'sup_01',
      fullName: 'أ. سارة محمد (مشرفة)',
      role: UserRole.supervisor,
      username: 'sup_01',
      password: r'Sup@202',
      busLine: 'خط أسيوط - الجامعة',
      phone: '+201033333333',
    ),
  ];

  static final List<EmergencyAlert> _alerts = [];

  static LoginResult login({
    required UserRole role,
    required String username,
    required String password,
  }) {
    ManagedAccount? matched;
    try {
      matched = _accounts.firstWhere(
        (acc) =>
            acc.role == role &&
            acc.username.trim() == username.trim() &&
            acc.password == password,
      );
    } catch (_) {
      matched = null;
    }

    if (matched == null) {
      return LoginResult(
        status: LoginStatus.invalidCredentials,
        message:
            'اسم المستخدم أو كلمة المرور غير صحيحة لدور (${role.arabicName}).',
      );
    }

    if (matched.isSuspended) {
      return LoginResult(
        status: LoginStatus.accountSuspended,
        account: matched,
        message:
            'تم إيقاف هذا الحساب مؤقتاً من قبل الإدارة. يرجى التواصل مع المدير.',
      );
    }

    if (matched.role == UserRole.parent && matched.isSubscriptionExpired) {
      return LoginResult(
        status: LoginStatus.subscriptionExpired,
        account: matched,
        message: 'تم انتهاء الاشتراك الخاص بك',
      );
    }

    return LoginResult(
      status: LoginStatus.success,
      account: matched,
      message: 'تم تسجيل الدخول بنجاح',
    );
  }

  static String generateStrongPassword({String prefix = 'Bus'}) {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rand = Random.secure();
    final code =
        List.generate(5, (_) => chars[rand.nextInt(chars.length)]).join();
    return '$prefix@$code';
  }

  static String generateMonthlyCode({int serial = 1}) {
    final now = DateTime.now();
    const months = [
      'JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN',
      'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'
    ];
    final m = months[now.month - 1];
    final rand = Random.secure();
    final numPart = 100 + rand.nextInt(899);
    return 'LOLY-$m-$numPart$serial';
  }

  static List<ManagedAccount> getManagedUsersForManager(
    ManagedAccount requester,
  ) {
    if (requester.role != UserRole.manager) {
      throw Exception('غير مصرح: صلاحية المدير فقط');
    }
    return _accounts.where((a) => a.role != UserRole.manager).toList();
  }

  static List<ManagedAccount> getParentsForManager(ManagedAccount requester) {
    if (requester.role != UserRole.manager) {
      throw Exception('غير مصرح: صلاحية المدير فقط');
    }
    return _accounts.where((a) => a.role == UserRole.parent).toList();
  }

  static void addAccount(ManagedAccount requester, ManagedAccount newAccount) {
    if (requester.role != UserRole.manager) {
      throw Exception('غير مصرح: صلاحية المدير فقط');
    }
    _accounts.add(newAccount);
  }

  /// متاح للمدير فقط: تعيين أو تعديل الكود الشهري لولي أمر معين وتجديد/تحديد صلاحيته
  static void setParentMonthlyCode({
    required ManagedAccount requester,
    required String parentId,
    required String monthlyCode,
    bool extend30Days = true,
  }) {
    if (requester.role != UserRole.manager) {
      throw Exception('غير مصرح: صلاحية المدير فقط');
    }
    final parent = _accounts.firstWhere(
      (a) => a.id == parentId && a.role == UserRole.parent,
    );
    parent.monthlyActivationCode = monthlyCode.trim();
    parent.lastCodeActivatedAt = DateTime.now();
    if (extend30Days) {
      final base = (parent.subscriptionExpiry != null &&
              parent.subscriptionExpiry!.isAfter(DateTime.now()))
          ? parent.subscriptionExpiry!
          : DateTime.now();
      parent.subscriptionExpiry = base.add(const Duration(days: 30));
      parent.isSuspended = false;
    }
  }

  /// تفعيل اشتراك ولي الأمر بالكود الشهري الذي أعطاه له المدير
  static bool activateParentByCode({
    required ManagedAccount parent,
    required String enteredCode,
    int days = 30,
  }) {
    final expected = parent.monthlyActivationCode.trim();
    if (expected.isEmpty || enteredCode.trim() != expected) {
      return false;
    }
    final base = (parent.subscriptionExpiry != null &&
            parent.subscriptionExpiry!.isAfter(DateTime.now()))
        ? parent.subscriptionExpiry!
        : DateTime.now();
    parent.subscriptionExpiry = base.add(Duration(days: days));
    parent.isSuspended = false;
    parent.lastCodeActivatedAt = DateTime.now();
    return true;
  }

  static void updateAccountByManager({
    required ManagedAccount requester,
    required String targetId,
    required String newUsername,
    required String newPassword,
    required String newBusLine,
    required bool isSuspended,
    String? newMonthlyCode,
    DateTime? newSubscriptionExpiry,
  }) {
    if (requester.role != UserRole.manager) {
      throw Exception('غير مصرح: صلاحية المدير فقط');
    }
    final target = _accounts.firstWhere((a) => a.id == targetId);
    final passwordChanged = target.password != newPassword;
    target.username = newUsername.trim();
    target.password = newPassword;
    target.busLine = newBusLine.trim();
    target.isSuspended = isSuspended;
    if (target.role == UserRole.parent) {
      if (newMonthlyCode != null) {
        target.monthlyActivationCode = newMonthlyCode.trim();
      }
      if (newSubscriptionExpiry != null) {
        target.subscriptionExpiry = newSubscriptionExpiry;
      }
    }
    if (passwordChanged) {
      target.passwordUpdatedAt = DateTime.now();
    }
  }

  static String rotateSinglePassword(
    ManagedAccount requester,
    String targetId,
  ) {
    if (requester.role != UserRole.manager) {
      throw Exception('غير مصرح: صلاحية المدير فقط');
    }
    final target = _accounts.firstWhere((a) => a.id == targetId);
    final prefix = target.role == UserRole.parent
        ? 'Par'
        : target.role == UserRole.driver
            ? 'Drv'
            : 'Sup';
    target.password = generateStrongPassword(prefix: prefix);
    target.passwordUpdatedAt = DateTime.now();
    return target.password;
  }

  static void rotateAllPasswords(ManagedAccount requester) {
    if (requester.role != UserRole.manager) {
      throw Exception('غير مصرح: صلاحية المدير فقط');
    }
    for (final acc in _accounts.where((a) => a.role != UserRole.manager)) {
      final prefix = acc.role == UserRole.parent
          ? 'Par'
          : acc.role == UserRole.driver
              ? 'Drv'
              : 'Sup';
      acc.password = generateStrongPassword(prefix: prefix);
      acc.passwordUpdatedAt = DateTime.now();
    }
  }

  static void toggleSuspendAccount(
    ManagedAccount requester,
    String targetId,
    bool suspend,
  ) {
    if (requester.role != UserRole.manager) {
      throw Exception('غير مصرح: صلاحية المدير فقط');
    }
    final target = _accounts.firstWhere((a) => a.id == targetId);
    target.isSuspended = suspend;
  }

  static void renewMonthlySubscription(
    ManagedAccount requester,
    String parentId, {
    int days = 30,
  }) {
    if (requester.role != UserRole.manager) {
      throw Exception('غير مصرح: صلاحية المدير فقط');
    }
    final target = _accounts.firstWhere((a) => a.id == parentId);
    final baseDate =
        (target.subscriptionExpiry != null &&
                target.subscriptionExpiry!.isAfter(DateTime.now()))
            ? target.subscriptionExpiry!
            : DateTime.now();
    target.subscriptionExpiry = baseDate.add(Duration(days: days));
    target.isSuspended = false;
  }

  static void logEmergencyAlert(EmergencyAlert alert) {
    _alerts.insert(0, alert);
  }

  static List<EmergencyAlert> getEmergencyAlerts() => List.unmodifiable(_alerts);
}
