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
      MaterialPageRoute(
        builder: (_) => MainDashboardScreen(
          userName: name,
          role: _selectedRole,
          roleLabel: _roleName(_selectedRole),
          activeCode: _selectedRole == UserRole.parent
              ? (matchedCode?.code ?? enteredCode)
              : 'صلاحية ${_roleName(_selectedRole)}',
          codes: widget.codes,
          notices: widget.notices,
          routes: widget.routes,
          onAddCode: widget.onAddCode,
          onToggleCode: widget.onToggleCode,
          onAddNotice: widget.onAddNotice,
          onUpdateRouteStatus: widget.onUpdateRouteStatus,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Loly Bus Assiut'),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                color: const Color(0xFFE3F2FD),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: const [
                      Icon(Icons.directions_bus, size: 44, color: Color(0xFF0D47A1)),
                      SizedBox(height: 8),
                      Text(
                        'منظومة نقل أسيوط - Loly Bus Assiut',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 4),
                      Text(
                        'إدارة الأدوار • أكواد التفعيل الشهرية • رسائل العطلات اليومية',
                        style: TextStyle(fontSize: 13),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<UserRole>(
                value: _selectedRole,
                decoration: const InputDecoration(
                  labelText: 'اختر الدور',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.badge),
                ),
                items: UserRole.values
                    .map(
                      (r) => DropdownMenuItem(
                        value: r,
                        child: Text(_roleName(r)),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) {
                    setState(() {
                      _selectedRole = val;
                      _errorText = null;
                    });
                  }
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'الاسم',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              if (_selectedRole == UserRole.parent) ...[
                const SizedBox(height: 12),
                TextField(
                  controller: _codeController,
                  decoration: const InputDecoration(
                    labelText: 'كود التفعيل الشهري',
                    helperText: 'كود تجريبي جاهز: LOLY-ASSIUT-01',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.vpn_key),
                  ),
                ),
              ],
              if (_errorText != null) ...[
                const SizedBox(height: 10),
                Text(
                  _errorText!,
                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _login,
                icon: const Icon(Icons.login),
                label: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text('دخول إلى النظام', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MainDashboardScreen extends StatefulWidget {
  final String userName;
  final UserRole role;
  final String roleLabel;
  final String activeCode;
  final List<ActivationCodeItem> codes;
  final List<HolidayNotice> notices;
  final List<BusRouteItem> routes;
  final void Function(ActivationCodeItem) onAddCode;
  final void Function(int, bool) onToggleCode;
  final void Function(HolidayNotice) onAddNotice;
  final void Function(int, String) onUpdateRouteStatus;

  const MainDashboardScreen({
    super.key,
    required this.userName,
    required this.role,
    required this.roleLabel,
    required this.activeCode,
    required this.codes,
    required this.notices,
    required this.routes,
    required this.onAddCode,
    required this.onToggleCode,
    required this.onAddNotice,
    required this.onUpdateRouteStatus,
  });

  @override
  State<MainDashboardScreen> createState() => _MainDashboardScreenState();
}

class _MainDashboardScreenState extends State<MainDashboardScreen> {
  int _currentTab = 0;

  final TextEditingController _holidayTitleController = TextEditingController();
  final TextEditingController _holidayMsgController = TextEditingController();

  final TextEditingController _newCodeController = TextEditingController();
  final TextEditingController _newOwnerController = TextEditingController();
  final TextEditingController _newLineController =
      TextEditingController(text: 'خط الجامعة - الهلالي');

  bool get _canManageHolidays =>
      widget.role == UserRole.admin || widget.role == UserRole.supervisor;

  bool get _canManageCodes => widget.role == UserRole.admin;

  bool get _canUpdateRoutes =>
      widget.role == UserRole.admin ||
      widget.role == UserRole.driver ||
      widget.role == UserRole.supervisor;

  void _publishHoliday() {
    final title = _holidayTitleController.text.trim();
    final msg = _holidayMsgController.text.trim();
    if (title.isEmpty || msg.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اكتب عنوان الرسالة ونص العطلة أولاً')),
      );
      return;
    }

    widget.onAddNotice(
      HolidayNotice(
        title: title,
        message: msg,
        authorRole: '${widget.roleLabel}: ${widget.userName}',
        createdAt: 'الآن',
      ),
    );
    _holidayTitleController.clear();
    _holidayMsgController.clear();
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم نشر رسالة العطلة بنجاح')),
    );
  }

  void _createActivationCode() {
    final code = _newCodeController.text.trim().toUpperCase();
    final owner = _newOwnerController.text.trim();
    final line = _newLineController.text.trim();

    if (code.isEmpty || owner.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اكتب الكود واسم المشترك')),
      );
      return;
    }

    widget.onAddCode(
      ActivationCodeItem(
        code: code,
        ownerName: owner,
        lineName: line.isEmpty ? 'خط أسيوط' : line,
        monthLabel: 'اشتراك شهري فعال',
        isActive: true,
      ),
    );
    _newCodeController.clear();
    _newOwnerController.clear();
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم إضافة وتفعيل الكود $code')),
    );
  }

  Widget _buildHolidaysTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.verified_user, color: Color(0xFF0D47A1)),
            title: Text('${widget.userName} (${widget.roleLabel})'),
            subtitle: Text(widget.activeCode),
          ),
        ),
        if (_canManageHolidays) ...[
          const SizedBox(height: 16),
          const Text(
            'إرسال رسالة عطلة أو تنبيه يومي',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _holidayTitleController,
            decoration: const InputDecoration(
              labelText: 'عنوان التنبيه (مثال: عطلة رسمية اليوم)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _holidayMsgController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'تفاصيل العطلة أو تعديل المواعيد',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          FilledButton.icon(
            onPressed: _publishHoliday,
            icon: const Icon(Icons.campaign),
            label: const Text('نشر الرسالة'),
          ),
        ],
        const SizedBox(height: 20),
        const Text(
          'سجل رسائل العطلات والتنبيهات',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...widget.notices.map(
          (n) => Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: const Icon(Icons.event_available, color: Colors.orange),
              title: Text(n.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(n.message),
                  const SizedBox(height: 6),
                  Text(
                    'بواسطة: ${n.authorRole} • ${n.createdAt}',
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRoutesTab() {
    const statuses = ['جاهز للتحرك', 'في الطريق', 'تم الوصول', 'متوقف / عطلة'];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: widget.routes.length,
      itemBuilder: (context, index) {
        final route = widget.routes[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  route.routeName,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text('السائق: ${route.driverName} | المشرف: ${route.supervisorName}'),
                Text('عدد الركاب: ${route.passengersCount}'),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Text('الحالة الحالية: ', style: TextStyle(fontWeight: FontWeight.bold)),
                    Chip(label: Text(route.status)),
                  ],
                ),
                if (_canUpdateRoutes) ...[
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: statuses.contains(route.status) ? route.status : statuses.first,
                    decoration: const InputDecoration(
                      labelText: 'تحديث حالة الرحلة',
                      border: OutlineInputBorder(),
                    ),
                    items: statuses
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        widget.onUpdateRouteStatus(index, val);
                        setState(() {});
                      }
                    },
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCodesTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (_canManageCodes) ...[
          const Text(
            'إضافة كود اشتراك شهري جديد',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _newCodeController,
            decoration: const InputDecoration(
              labelText: 'الكود (مثال: LOLY-ASSIUT-05)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _newOwnerController,
            decoration: const InputDecoration(
              labelText: 'اسم ولي الأمر أو الطالب',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _newLineController,
            decoration: const InputDecoration(
              labelText: 'الخط في أسيوط',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
    
