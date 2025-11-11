import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/custom_text_field.dart';

/// Pantalla de Login y Registro
/// Usa CustomTextField y guarda datos en SharedPreferences
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  // Llave para el formulario
  final _formKey = GlobalKey<FormState>();

  // Controladores de texto
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _lastnameController = TextEditingController();
  final _emailRegController = TextEditingController();
  final _passwordRegController = TextEditingController();

  // Estado del formulario (login o registro)
  bool _isLogin = true;

  // Controlador de animación para transición suave
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Animación de entrada
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    // Liberar controladores
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _lastnameController.dispose();
    _emailRegController.dispose();
    _passwordRegController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  /// Guarda el usuario en SharedPreferences y navega al perfil
  Future<void> _saveUserAndNavigate(
    String email,
    String name,
    String lastname,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_email', email);
    await prefs.setString('user_name', name);
    await prefs.setString('user_lastname', lastname);

    if (mounted) {
      Navigator.pushReplacementNamed(context, '/profile');
    }
  }

  /// Validación y login
  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      _saveUserAndNavigate(_emailController.text, 'Usuario', 'Demo');
    }
  }

  /// Validación y registro
  void _handleRegister() {
    if (_formKey.currentState!.validate()) {
      _saveUserAndNavigate(
        _emailRegController.text,
        _nameController.text,
        _lastnameController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Icon(Icons.person_outline, color: Colors.grey.shade600),
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // Logo
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'assets/images/bag.png',
                      width: 90,
                      height: 90,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            color: Colors.orange.shade50,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(
                            Icons.shopping_bag,
                            size: 45,
                            color: Colors.orange.shade700,
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Título
                  const Text(
                    'GROCERIES',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                      letterSpacing: 1.5,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Formulario condicional
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    transitionBuilder: (child, animation) {
                      return FadeTransition(opacity: animation, child: child);
                    },
                    child: _isLogin ? _buildLoginForm() : _buildRegisterForm(),
                  ),

                  const SizedBox(height: 24),

                  // Botón para cambiar entre login/registro
                  TextButton(
                    onPressed: () {
                      setState(() => _isLogin = !_isLogin);
                      _animationController.reset();
                      _animationController.forward();
                    },
                    child: Text(
                      _isLogin
                          ? '¿No tienes cuenta? Regístrate'
                          : '¿Ya tienes cuenta? Inicia sesión',
                      style: const TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Formulario de Login
  Widget _buildLoginForm() {
    return Column(
      key: const ValueKey('login'),
      children: [
        CustomTextField(
          controller: _emailController,
          label: 'Correo electrónico',
          prefixIcon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Ingresa tu correo';
            }
            if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
              return 'Correo inválido';
            }
            return null;
          },
        ),
        const SizedBox(height: 18),
        CustomTextField(
          controller: _passwordController,
          label: 'Contraseña',
          prefixIcon: Icons.lock_outline,
          obscureText: true,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Ingresa tu contraseña';
            }
            if (value.length < 6) {
              return 'Mínimo 6 caracteres';
            }
            return null;
          },
        ),
        const SizedBox(height: 28),
        _buildActionButton(label: 'Iniciar sesión', onPressed: _handleLogin),
      ],
    );
  }

  /// Formulario de Registro
  Widget _buildRegisterForm() {
    return Column(
      key: const ValueKey('register'),
      children: [
        CustomTextField(
          controller: _nameController,
          label: 'Nombre(s)',
          prefixIcon: Icons.person_outline,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Ingresa tu nombre';
            }
            return null;
          },
        ),
        const SizedBox(height: 18),
        CustomTextField(
          controller: _lastnameController,
          label: 'Apellido',
          prefixIcon: Icons.person_outline,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Ingresa tu apellido';
            }
            return null;
          },
        ),
        const SizedBox(height: 18),
        CustomTextField(
          controller: _emailRegController,
          label: 'Correo electrónico',
          prefixIcon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Ingresa tu correo';
            }
            if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
              return 'Correo inválido';
            }
            return null;
          },
        ),
        const SizedBox(height: 18),
        CustomTextField(
          controller: _passwordRegController,
          label: 'Contraseña',
          prefixIcon: Icons.lock_outline,
          obscureText: true,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Ingresa tu contraseña';
            }
            if (value.length < 6) {
              return 'Mínimo 6 caracteres';
            }
            return null;
          },
        ),
        const SizedBox(height: 28),
        _buildActionButton(label: 'Registrarse', onPressed: _handleRegister),
      ],
    );
  }

  /// Botón de acción estilizado
  Widget _buildActionButton({
    required String label,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          shadowColor: Colors.orange.withOpacity(0.4),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}
