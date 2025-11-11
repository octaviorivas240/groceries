import 'package:flutter/material.dart';

/// Pantalla principal: Dulcería
/// Todas las categorías navegables + diseño premium
class DulceriaScreen extends StatefulWidget {
  const DulceriaScreen({super.key});

  @override
  State<DulceriaScreen> createState() => _DulceriaScreenState();
}

class _DulceriaScreenState extends State<DulceriaScreen>
    with SingleTickerProviderStateMixin {
  int _selectedIndex = 2;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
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
    _animationController.dispose();
    super.dispose();
  }

  void _onNavTap(int index) {
    setState(() => _selectedIndex = index);

    switch (index) {
      case 0:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pedidos - Próximamente')),
        );
        break;
      case 1:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Favoritos - Próximamente')),
        );
        break;
      case 2:
        break; // Ya estás en Inicio
      case 3:
        Navigator.pushNamed(context, '/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.orange,
        elevation: 0,
        title: const Text(
          'Dulcería',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Carrito - Próximamente')),
              );
            },
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          children: [
            // Banner promocional
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.orange.shade600, Colors.orange.shade400],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          '¡Oferta del día!',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          '2x1 en paletas y gomitas',
                          style: TextStyle(fontSize: 15, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.local_offer,
                        color: Colors.white, size: 32),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Categorías',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // === TODAS LAS CATEGORÍAS NAVEGABLES ===
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _buildCategoryCard(
                    title: 'Caramelos',
                    subtitle: 'Dulces duros y suaves',
                    icon: Icons.cake,
                    color: Colors.pink.shade400,
                    onTap: () => Navigator.pushNamed(context, '/dulces'),
                  ),
                  const SizedBox(height: 16),
                  _buildCategoryCard(
                    title: 'Paletas',
                    subtitle: 'De todos los sabores',
                    icon: Icons.icecream,
                    color: Colors.red.shade400,
                    onTap: () => Navigator.pushNamed(context, '/snack'),
                  ),
                  const SizedBox(height: 16),
                  _buildCategoryCard(
                    title: 'Chicles',
                    subtitle: 'Sin azúcar y con sabor',
                    icon: Icons.bubble_chart,
                    color: Colors.purple.shade400,
                    onTap: () => Navigator.pushNamed(context, '/snack'),
                  ),
                  const SizedBox(height: 16),
                  _buildCategoryCard(
                    title: 'Gomitas',
                    subtitle: 'Ositos, gusanos y más',
                    icon: Icons.auto_awesome,
                    color: Colors.green.shade400,
                    onTap: () => Navigator.pushNamed(context, '/snack'),
                  ),
                  const SizedBox(height: 16),
                  _buildCategoryCard(
                    title: 'Panadería',
                    subtitle: 'Pan dulce, conchas, donas',
                    icon: Icons.bakery_dining,
                    color: Colors.amber.shade700,
                    onTap: () => Navigator.pushNamed(context, '/panaderia'),
                  ),
                  const SizedBox(height: 16),
                  _buildCategoryCard(
                    title: 'Bebidas',
                    subtitle: 'Refrescos, jugos, aguas frescas',
                    icon: Icons.local_drink,
                    color: Colors.blue.shade600,
                    onTap: () => Navigator.pushNamed(context, '/bebidas'),
                  ),
                  const SizedBox(height: 16),
                  _buildCategoryCard(
                    title: 'Abarrotes',
                    subtitle: 'Tortillas, frutas, verduras',
                    icon: Icons.shopping_basket,
                    color: Colors.brown.shade600,
                    onTap: () => Navigator.pushNamed(context, '/abarrotes'),
                  ),
                  const SizedBox(height: 100), // Espacio para el bottom nav
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildCategoryCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              blurRadius: 15,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(color: Colors.grey.shade200, width: 1),
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: color, size: 32),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87)),
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style:
                          TextStyle(fontSize: 14, color: Colors.grey.shade600)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios,
                color: Colors.grey.shade400, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 20,
              offset: const Offset(0, -2)),
        ],
      ),
      child: const SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                  icon: Icons.location_on_outlined, label: 'Pedidos', index: 0),
              _NavItem(
                  icon: Icons.favorite_border, label: 'Favoritos', index: 1),
              _NavItem(icon: Icons.home, label: 'Inicio', index: 2),
              _NavItem(icon: Icons.person_outline, label: 'Perfil', index: 3),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index;
  const _NavItem(
      {required this.icon, required this.label, required this.index});

  @override
  Widget build(BuildContext context) {
    final state = context.findAncestorStateOfType<_DulceriaScreenState>()!;
    final bool isSelected = state._selectedIndex == index;

    return GestureDetector(
      onTap: () => state._onNavTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: isSelected
                ? BoxDecoration(
                    color: Colors.orange.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12))
                : null,
            child: Icon(icon,
                color: isSelected ? Colors.orange : Colors.grey.shade600,
                size: 26),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.orange : Colors.grey.shade600,
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
