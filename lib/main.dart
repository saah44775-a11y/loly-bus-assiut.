import 'package:flutter/material.dart';

void main() {
  runApp(const LolyBusAssiutApp());
}

enum UserRole { admin, parent, driver, supervisor }

class ActivationCodeItem {
  final String code;
  final String ownerName;
  final String lineName;
  final String monthLabel;
  bool isActive;

  ActivationCodeItem({
    required this.code,
    required this.ownerName,
    required this.lineName,
    required this.monthLabel,
    this.isActive = true,
  });
}

class HolidayNotice {
  final String title;
  final String message;
  final String authorRole;
  final String createdAt;

  HolidayNotice({
    required this.title,
    required this.message,
    required this.authorRole,
    required this.createdAt,
  });
}

class BusRouteItem {
  final String routeName;
  final String driverName;
  final String supervisorName;
  final int passengersCount;
  String status;

  BusRouteItem({
    required this.routeName,
    required this.driverName,
    required this.supervisorName,
    required this.passengersCount,
    required this.status,
  });
}

class LolyBusAssiutApp extends StatelessWidget {
  const LolyBusAssiutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Loly Bus Assiut',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D47A1),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const AppRootController(),
    );
  }
}

class AppRootController extends StatefulWidget {
  const AppRootController({super.key});

  @override
  State<AppRootController> createState() => _AppRootControllerState();
}

class _AppRootControllerState extends State<AppRootController> {
  final List<ActivationCodeItem> _codes = [
    ActivationCodeItem(
      code: 'LOLY-ASSIUT-01',
      ownerName: 'أحمد محمود (ولي أمر)',
      lineName: 'خط الجامعة - الهلالي',
      monthLabel: 'اشتراك شهري فعال',
      isActive: true,
    ),
    ActivationCodeItem(
      code: 'LOLY-ASSIUT-02',
      ownerName: 'منى السيد (ولي أمر)',
      lineName: 'خط الأزهر - الوليدية',
      monthLabel: 'اشتراك شهري فعال',
      isActive: true,
    ),
    ActivationCodeItem(
      code: 'LOLY-EXPIRED-99',
      ownerName: 'حساب متوقف',
      lineName: 'خط أسيوط الجديدة',
      monthLabel: 'موقوف يدوياً',
      isActive: false,
    ),
  ];

  final List<HolidayNotice> _notices = [
    HolidayNotice(
      title: 'تنبيه الرحلات اليومية - أسيوط',
      message: 'الرحلات الصباحية والمسائية تعمل في مواعيدها المعتادة على جميع الخطوط.',
      authorRole: 'إدارة النظام',
      createdAt: 'اليوم',
    ),
  ];

  final List<BusRouteItem> _routes = [
    BusRouteItem(
      routeName: 'خط 1: جامعة أسيوط - الهلالي - الحمراء',
      driverName: 'كابتن محمود حسن',
      supervisorName: 'أ/ هبة علي',
      passengersCount: 24,
      status: 'جاهز للتحرك',
    ),
    BusRouteItem(
      routeName: 'خط 2: الوليدية - وسط البلد - الأزهر',
      driverName: 'كابتن كريم إبراهيم',
      supervisorName: 'أ/ سارة محمد',
      passengersCount: 19,
      status: 'في الطريق',
    ),
    BusRouteItem(
      routeName: 'خط 3: أسيوط الجديدة - المعلمين',
      driverName: 'كابتن طارق صلاح',
      supervisorName: 'أ/ هبة علي',
      passengersCount: 16,
      status: 'جاهز للتحرك',
    ),
  ];

  void _addCode(ActivationCodeItem item) {
    setState(() {
      _codes.insert(0, item);
    });
  }

  void _toggleCode(int index, bool value) {
    setState(() {
      _codes[index].isActive = value;
      _codes[index].monthLabel = value ? 'اشتراك شهري فعال' : 'موقوف يدوياً';
    });
  }

  void _addNotice(HolidayNotice notice) {
    setState(() {
      _notices.insert(0, notice);
    });
  }

  void _updateRouteStatus(int index, String newStatus) {
    setState(() {
      _routes[index].status = newStatus;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LoginScreen(
      codes: _codes,
      notices: _notices,
      routes: _routes,
      onAddCode: _addCode,
      onToggleCode: _toggleCode,
      onAddNotice: _addNotice,
      onUpdateRouteStatus: _updateRouteStatus,
    );
  }
}

class LoginScreen extends StatefulWidget {
  final List<ActivationCodeItem> codes;
  final List<HolidayNotice> notices;
  final List<BusRouteItem> routes;
  final void Function(ActivationCodeItem) onAddCode;
  final void Function(int, bool) onToggleCode;
  final void Function(HolidayNotice) onAddNotice;
  final void Function(int, String) onUpdateRouteStatus;

  const LoginScreen({
    super.key,
    required this.codes,
    required this.notices,
    required this.routes,
    required this.onAddCode,
    required this.onToggleCode,
    required this.onAddNotice,
    required this.onUpdateRouteStatus,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _codeController =
      TextEditingController(text: 'LOLY-ASSIUT-01');
  UserRole _selectedRole = UserRole.parent;
  String? _errorText;

  String _roleName(UserRole role) {
    switch (role) {
      case UserRole.admin:
        return 'مدير';
      case UserRole.parent:
        return 'ولي أمر';
      case UserRole.driver:
        return 'سائق';
      case UserRole.supervisor:
        return 'مشرف';
    }
  }

  void _login() {
    final name = _nameController.text.trim();
    final enteredCode = _codeController.text.trim().toUpperCase();

    if (name.isEmpty) {
      setState(() {
        _errorText = 'من فضلك اكتب الاسم أولاً.';
      });
      return;
    }

    ActivationCodeItem? matchedCode;
    if (_selectedRole == UserRole.parent) {
      for (final item in widget.codes) {
        if (item.code.toUpperCase() == enteredCode) {
          matchedCode = item;
          break;
        }
      }
      if (matchedCode == null) {
        setState(() {
          _errorText = 'كود التفعيل غير صحيح. جرّب: LOLY-ASSIUT-01';
        });
        return;
      }
      if (!matchedCode.isActive) {
        setState(() {
          _errorText = 'هذا الكود متوقف حالياً. تواصل مع الإدارة لتفعيله.';
        });
        return;
      }
    }

    setState(() {
      _errorText = null;
    });

    Navigator.of(context).push(
