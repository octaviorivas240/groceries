import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; // IMPORT CORREGIDO

/// Pantalla de Configuración
/// Incluye switches, dropdown y cierre de sesión
class ConfigScreen extends StatefulWidget {
  const ConfigScreen({super.key});

  @override
  State<ConfigScreen> createState() => _ConfigScreenState();
}

class _ConfigScreenState extends State<ConfigScreen>
    with SingleTickerProviderStateMixin {
  // Estados de configuración
  bool _darkMode = false;
  bool _autoLogin = true;
  bool _rememberLogin = true;
  bool _pinEnabled = false;
  String _language = 'Español';

  // Animación de entrada
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Animación suave
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  /// Cierra sesión y limpia SharedPreferences
  Future<void> _signOut() async {
    final prefs = await SharedPreferences.getInstance(); // AHORA RECONOCIDO
    await prefs.clear();

    if (mounted) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/login',
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Configuración',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          children: [
            const SizedBox(height: 12),

            // Sección: Apariencia
            _buildSectionHeader('Apariencia'),
            _buildSwitchTile(
              title: 'Modo Oscuro',
              value: _darkMode,
              onChanged: (value) {
                setState(() => _darkMode = value);
                // TODO: Implementar tema oscuro
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(value
                        ? 'Modo oscuro activado'
                        : 'Modo oscuro desactivado'),
                    backgroundColor: value ? Colors.grey[800] : Colors.orange,
                  ),
                );
              },
              icon: Icons.dark_mode_outlined,
            ),

            const Divider(height: 32),

            // Sección: Seguridad
            _buildSectionHeader('Seguridad'),
            _buildSwitchTile(
              title: 'Auto-login',
              value: _autoLogin,
              onChanged: (value) => setState(() => _autoLogin = value),
              icon: Icons.login,
            ),
            _buildSwitchTile(
              title: 'Recordar datos de login',
              value: _rememberLogin,
              onChanged: (value) => setState(() => _rememberLogin = value),
              icon: Icons.save_outlined,
            ),
            _buildSwitchTile(
              title: 'Código PIN',
              value: _pinEnabled,
              onChanged: (value) {
                setState(() => _pinEnabled = value);
                if (value) {
                  // TODO: Mostrar diálogo para configurar PIN
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content:
                            Text('Configura tu PIN en la siguiente pantalla')),
                  );
                }
              },
              icon: Icons.pin,
            ),

            const Divider(height: 32),

            // Sección: Idioma
            _buildSectionHeader('Idioma'),
            _buildDropdownTile(),

            const Divider(height: 32),

            // Sección: Soporte
            _buildSectionHeader('Soporte'),
            _buildActionTile(
              title: 'Ayuda y Soporte',
              icon: Icons.help_outline,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text('Contacta a soporte@groceries.mx')),
                );
              },
            ),
            _buildActionTile(
              title: 'Términos y Condiciones',
              icon: Icons.description_outlined,
              onTap: () {
                // TODO: Abrir PDF o web
              },
            ),
            _buildActionTile(
              title: 'Política de Privacidad',
              icon: Icons.privacy_tip_outlined,
              onTap: () {
                // TODO: Abrir web
              },
            ),

            const Divider(height: 32),

            // Botón de Cerrar Sesión
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: _signOut,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade600,
                    foregroundColor: Colors.white,
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout, size: 20),
                      SizedBox(width: 10),
                      Text(
                        'Cerrar Sesión',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Versión de la app
            Center(
              child: Text(
                'Versión 1.0.0 • México 2025',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade500,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  /// Encabezado de sección
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: Colors.orange.shade700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  /// Switch con ícono (CORREGIDO: activeColor → activeThumbColor)
  Widget _buildSwitchTile({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.06), // CORREGIDO
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SwitchListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        secondary: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.orange.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.orange.shade700, size: 22),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        value: value,
        onChanged: onChanged,
        activeThumbColor: Colors.orange, // CORREGIDO
        activeTrackColor: Colors.orange.shade100,
        inactiveThumbColor: Colors.grey.shade400,
        inactiveTrackColor: Colors.grey.shade300,
      ),
    );
  }

  /// Dropdown de idioma
  Widget _buildDropdownTile() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.06), // CORREGIDO
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.language, color: Colors.orange, size: 22),
          ),
          const SizedBox(width: 16),
          const Text(
            'Idioma',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const Spacer(),
          DropdownButton<String>(
            value: _language,
            underline: const SizedBox(),
            icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey.shade600),
            items: ['Español', 'English', 'Português'].map((lang) {
              return DropdownMenuItem(
                value: lang,
                child: Text(
                  lang,
                  style: const TextStyle(fontSize: 15),
                ),
              );
            }).toList(),
            onChanged: (value) {
              setState(() => _language = value!);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Idioma cambiado a $value')),
              );
            },
          ),
        ],
      ),
    );
  }

  /// Acción clickable
  Widget _buildActionTile({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.06), // CORREGIDO
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.orange.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.orange.shade700, size: 22),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        trailing: Icon(Icons.chevron_right, color: Colors.grey.shade500),
        onTap: onTap,
      ),
    );
  }
}
