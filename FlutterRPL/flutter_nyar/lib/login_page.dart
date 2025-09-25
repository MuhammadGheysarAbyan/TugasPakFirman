import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'dashboard_sidebar.dart';
import 'dashboard_footer.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _u = TextEditingController();
  final _p = TextEditingController();
  bool _loading = false;

  Future<void> _submit({bool useSidebar = true}) async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    final r = await AuthService.login(_u.text, _p.text);
    setState(() => _loading = false);

    if (r.success) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => useSidebar
              ? DashboardSidebar(fullName: r.data!['full_name'])
              : DashboardFooter(fullName: r.data!['full_name']),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(r.message)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: _u,
                decoration: const InputDecoration(
                  labelText: 'Username',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v!.isEmpty ? 'Username wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _p,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v!.isEmpty ? 'Password wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              _loading
                  ? const CircularProgressIndicator()
                  : Column(
                      children: [
                        ElevatedButton(
                          onPressed: () => _submit(useSidebar: true),
                          child: const Text('Login → Dashboard Sidebar'),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () => _submit(useSidebar: false),
                          child: const Text('Login → Dashboard Footer'),
                        ),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
