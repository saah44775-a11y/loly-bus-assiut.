import 'package:flutter/material.dart';

void main() {
  runApp(const LolyBusAssiutApp());
}

enum UserRole { admin, parent, driver, supervisor }

class LolyBusAssiutApp extends StatelessWidget {
  const LolyBusAssiutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Loly Bus Assiut',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0D47A1)),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();
  UserRole _selectedRole = UserRole.parent;
  String? _statusMessage;

  String _roleLabel(UserRole role) {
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

  void _handleLogin() {
    final name = _nameController.text.trim();
    final pass = _passwordController.text.trim();
    final code = _codeController.text.trim();

    if (name.isEmpty || pass.isEmpty) {
      setState(() {
        _statusMessage = 'يرجى إدخال الاسم وكلمة المرور.';
      });
      return;
    }

    if (_selectedRole == UserRole.parent && code.isEmpty) {
      setState(() {
        _statusMessage = 'يرجى إدخال كود التفعيل الشهري الخاص بولي الأمر.';
      });
      return;
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => DashboardScreen(
          userName: name,
          role: _selectedRole,
          roleTitle: _roleLabel(_selectedRole),
          activationCode: code.isEmpty ? 'ADMIN/STAFF' : code,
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
          title: const Text('Loly Bus Assiut - تسجيل الدخول'),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'إدارة نقل أسيوط',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<UserRole>(
                value: _selectedRole,
                decoration: const InputDecoration(
                  labelText: 'اختر الدور',
                  border: OutlineInputBorder(),
                ),
                items: UserRole.values
                    .map(
                      (role) => DropdownMenuItem(
                        value: role,
                        child: Text(_roleLabel(role)),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) {
                    setState(() => _selectedRole = val);
                  }
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'الاسم الكامل',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'كلمة المرور',
                  border: OutlineInputBorder(),
                ),
              ),
              if (_selectedRole == UserRole.parent) ...[
                const SizedBox(height: 12),
                TextField(
                  controller: _codeController,
                  decoration: const InputDecoration(
                    labelText: 'كود التفعيل الشهري',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
              if (_statusMessage != null) ...[
                const SizedBox(height: 12),
                Text(
                  _statusMessage!,
                  style: const TextStyle(color: Colors.red),
                ),
              ],
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _handleLogin,
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text('دخول', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  final String userName;
  final UserRole role;
  final String roleTitle;
  final String activationCode;

  const DashboardScreen({
    super.key,
    required this.userName,
    required this.role,
    required this.roleTitle,
    required this.activationCode,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final TextEditingController _holidayController =
      TextEditingController(text: 'لا توجد عطلات معلنة اليوم.');
  bool _isAccountActive = true;

  @override
  Widget build(BuildContext context) {
    final canEditHoliday =
        widget.role == UserRole.admin || widget.role == UserRole.supervisor;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text('لوحة ${widget.roleTitle}'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              },
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: ListTile(
                title: Text('مرحباً، ${widget.userName}'),
                subtitle: Text(
                  'الدور: ${widget.roleTitle} | كود التفعيل: ${widget.activationCode}',
                ),
                trailing: Switch(
                  value: _isAccountActive,
                  onChanged: widget.role == UserRole.admin
                      ? (val) => setState(() => _isAccountActive = val)
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'رسالة العطلات اليومية لأولياء الأمور',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _holidayController,
              readOnly: !canEditHoliday,
              maxLines: 3,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),
            if (canEditHoliday) ...[
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('تم تحديث رسالة العطلات')),
                  );
                },
                child: const Text('حفظ رسالة العطلات'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
