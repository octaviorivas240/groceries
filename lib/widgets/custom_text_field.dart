import 'package:flutter/material.dart';

/// Widget reutilizable para campos de texto con estilo consistente
/// Usado en login, registro y cualquier formulario
class CustomTextField extends StatelessWidget {
  // Controlador del campo
  final TextEditingController controller;

  // Etiqueta que aparece dentro del campo
  final String label;

  // Si el texto debe ocultarse (para contraseñas)
  final bool obscureText;

  // Icono al inicio del campo
  final IconData? prefixIcon;

  // Tipo de teclado (email, texto, número, etc.)
  final TextInputType? keyboardType;

  // Función de validación personalizada
  final String? Function(String?)? validator;

  // Callback cuando el texto cambia
  final Function(String)? onChanged;

  // Permite personalizar el color del borde enfocado
  final Color focusColor;

  // Constructor con parámetros opcionales
  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    this.obscureText = false,
    this.prefixIcon,
    this.keyboardType,
    this.validator,
    this.onChanged,
    this.focusColor = Colors.orange,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      onChanged: onChanged,
      validator: validator,
      style: const TextStyle(
        fontSize: 16,
        color: Colors.black87,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        // Etiqueta flotante
        labelText: label,
        labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),

        // Icono a la izquierda
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: focusColor, size: 22)
            : null,

        // Bordes redondeados
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 18,
        ),

        // Fondo del campo
        filled: true,
        fillColor: Colors.grey[50],

        // Borde normal
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1.2),
        ),

        // Borde cuando está enfocado
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: focusColor, width: 2.2),
        ),

        // Borde con error
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),

        // Borde enfocado con error
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.red, width: 2.0),
        ),

        // Estilo del texto de error
        errorStyle: const TextStyle(
          color: Colors.red,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),

        // Espaciado interno del error
        errorMaxLines: 2,
      ),
    );
  }
}
