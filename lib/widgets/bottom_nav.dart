import 'package:flutter/material.dart';

Widget buildBottomNav(BuildContext context, int selectedIndex) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 8),
    decoration: BoxDecoration(
      color: Colors.white,
      border: const Border(top: BorderSide(color: Colors.grey)),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _navItem(
            context, Icons.location_on_outlined, 'Pedidos', 0, selectedIndex),
        _navItem(context, Icons.favorite_border, 'Favoritos', 1, selectedIndex),
        _navItem(context, Icons.notifications_outlined, 'Notificaciones', 2,
            selectedIndex),
      ],
    ),
  );
}

Widget _navItem(BuildContext context, IconData icon, String label, int index,
    int selected) {
  final isSelected = index == selected;
  return GestureDetector(
    onTap: () {
      if (!isSelected) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$label - Próximamente')),
        );
      }
    },
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: isSelected ? Colors.purple : Colors.grey),
        Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.purple : Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    ),
  );
}
