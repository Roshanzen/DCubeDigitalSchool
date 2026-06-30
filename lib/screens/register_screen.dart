import 'package:edu_manage_pro/core/app_export.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  // Form State Values
  String _registerAs = 'Student';
  String? _selectedTitle;

  String _married = 'No';

  // Text Controllers
  final _firstNameController = TextEditingController();
  final _middleNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  InputDecoration _buildInputDecoration() {
    return InputDecoration(
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      isDense: true,
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Color(0xffcbd5e1), width: 1.0),
        borderRadius: BorderRadius.circular(6.0),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Color(0xff3f51b5), width: 1.5),
        borderRadius: BorderRadius.circular(6.0),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xff1e293b),
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _middleNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final result = await ApiService.postRequest('register', {
        'firstName': _firstNameController.text,
        'middleName': _middleNameController.text,
        'lastName': _lastNameController.text,
        'email': _emailController.text,
        'mobile': _mobileController.text,
        'username': _usernameController.text,
        'password': _passwordController.text,
        'registerAs': _registerAs,
        'title': _selectedTitle,
        'role': 'student',
        'married': _married,
      });

      if (mounted && result['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Registration successful! Please login.')),
        );
        Navigator.pushReplacementNamed(context, AppRoutes.loginScreen);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result['message'] ?? 'Registration failed')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffe9ecf4),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xff00a8e8), width: 2),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Icon(
                          Icons.grid_view_rounded,
                          size: 32,
                          color: Color(0xff00a8e8),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'CUBE',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff00a8e8),
                          letterSpacing: 1.5,
                        ),
                      ),
                      const Text(
                        'I.T. SOLUTION',
                        style: TextStyle(fontSize: 8, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Center(
                  child: Text(
                    'Register',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff1e293b),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                const Center(
                  child: Text(
                    'Create an account as a Student or Teacher',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xff3b82f6),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                _buildLabel('Register As'),
                Row(
                  children: [
                    Radio<String>(
                      value: 'Student',
                      groupValue: _registerAs,
                      activeColor: const Color(0xff3f51b5),
                      onChanged: (value) {
                        setState(() => _registerAs = value!);
                      },
                    ),
                    const Text('Student', style: TextStyle(color: Color(0xff334155))),
                    const SizedBox(width: 16),
                    Radio<String>(
                      value: 'Teacher',
                      groupValue: _registerAs,
                      activeColor: const Color(0xff3f51b5),
                      onChanged: (value) {
                        setState(() => _registerAs = value!);
                      },
                    ),
                    const Text('Teacher', style: TextStyle(color: Color(0xff334155))),
                  ],
                ),
                const SizedBox(height: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLabel('Title'),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedTitle,
                      decoration: _buildInputDecoration(),
                      hint: const Text('Select Title', style: TextStyle(color: Colors.grey, fontSize: 14)),
                      items: ['Mr.', 'Ms.', 'Mrs.', 'Dr.'].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (newValue) {
                        setState(() => _selectedTitle = newValue);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('First Name'),
                          TextFormField(
                            controller: _firstNameController,
                            decoration: _buildInputDecoration(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('Middle Name'),
                          TextFormField(
                            controller: _middleNameController,
                            decoration: _buildInputDecoration(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('Last Name'),
                          TextFormField(
                            controller: _lastNameController,
                            decoration: _buildInputDecoration(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildLabel('Married?'),
                Row(
                  children: [
                    Radio<String>(
                      value: 'Yes',
                      groupValue: _married,
                      activeColor: const Color(0xff3f51b5),
                      onChanged: (value) {
                        setState(() => _married = value!);
                      },
                    ),
                    const Text('Yes', style: TextStyle(color: Color(0xff334155))),
                    const SizedBox(width: 16),
                    Radio<String>(
                      value: 'No',
                      groupValue: _married,
                      activeColor: const Color(0xff3f51b5),
                      onChanged: (value) {
                        setState(() => _married = value!);
                      },
                    ),
                    const Text('No', style: TextStyle(color: Color(0xff334155))),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('Email'),
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            decoration: _buildInputDecoration(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('Mobile'),
                          TextFormField(
                            controller: _mobileController,
                            keyboardType: TextInputType.phone,
                            decoration: _buildInputDecoration(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildLabel('Username'),
                TextFormField(
                  controller: _usernameController,
                  decoration: _buildInputDecoration(),
                ),
                const SizedBox(height: 16),
                _buildLabel('Password'),
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: _buildInputDecoration().copyWith(
                    hintText: 'Enter your password',
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _register,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff3f51b5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      elevation: 0,
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text(
                            'Register',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Already have an account? ',
                        style: TextStyle(color: Color(0xff334155)),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacementNamed(context, AppRoutes.loginScreen);
                        },
                        child: const Text(
                          'Login',
                          style: TextStyle(
                            color: Color(0xff3f51b5),
                            fontWeight: FontWeight.w500,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}