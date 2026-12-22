
import 'package:material_ui/material_ui.dart';
import '../app_style.dart';
import '../widgets/labeled_field.dart';
import '../widgets/or_divider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  bool _obscure = true;
  bool _remember = false;

  void _login() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('ตรวจสอบข้อมูลเรียบร้อย'),
        ),
      );
    }
  }

  void _forgotPassword() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('กรุณาติดต่อผู้ดูแลระบบเพื่อรีเซ็ตรหัสผ่าน'),
      ),
    );
  }

  void _register() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('หน้าสมัครสมาชิกยังไม่พร้อมใช้งาน'),
      ),
    );
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 72),

                Center(
                  child: Container(
                    width: 72,
                    height: 72,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'MR',
                      style: AppText.logo,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'MeetRoom',
                  style: AppText.title,
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 8),

                const Text(
                  'จองห้องประชุมของคณะ',
                  style: AppText.subtitle,
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 40),

                LabeledField(
                  label: 'อีเมล',
                  child: TextFormField(
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      hintText: 'you@tni.ac.th',
                      prefixIcon: Icon(
                        Icons.email_outlined,
                        size: 18,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'กรุณากรอกอีเมล';
                      }

                      if (!RegExp(
                        r'^[^@\s]+@tni\.ac\.th$',
                      ).hasMatch(value.trim())) {
                        return 'กรุณาใช้อีเมล @tni.ac.th';
                      }

                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 16),

                LabeledField(
                  label: 'รหัสผ่าน',
                  child: TextFormField(
                    controller: _passCtrl,
                    obscureText: _obscure,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      hintText: 'กรอกรหัสผ่าน',
                      prefixIcon: const Icon(
                        Icons.lock_outline,
                        size: 18,
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscure
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          size: 18,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscure = !_obscure;
                          });
                        },
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'กรุณากรอกรหัสผ่าน';
                      }

                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    Checkbox(
                      value: _remember,
                      onChanged: (value) {
                        setState(() {
                          _remember = value ?? false;
                        });
                      },
                    ),
                    const Text(
                      'จดจำฉันไว้',
                      style: AppText.subtitle,
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: _forgotPassword,
                      child: const Text(
                        'ลืมรหัสผ่าน?',
                        style: AppText.link,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                ElevatedButton(
                  onPressed: _login,
                  child: const Text('เข้าสู่ระบบ'),
                ),

                const SizedBox(height: 16),
                const OrDivider(text: 'หรือ'),
                const SizedBox(height: 16),

                OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('เข้าสู่ระบบด้วยบัญชีคณะ'),
                      ),
                    );
                  },
                  child: const Text(
                    'เข้าสู่ระบบด้วยบัญชีคณะ',
                  ),
                ),

                const SizedBox(height: 40),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'ยังไม่มีบัญชี? ',
                      style: AppText.subtitle,
                    ),
                    TextButton(
                      onPressed: _register,
                      child: const Text(
                        'สมัครสมาชิก',
                        style: AppText.link,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
