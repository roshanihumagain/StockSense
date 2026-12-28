
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  static const Color darkGreen = Color(0xFF203F34);
  static const Color backgroundColor = Color(0xFFF7F7F3);

  int selectedIndex = 0;

  final List<String> titles = [
    'StockSense',
    'Inventory',
    'Orders',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          titles[selectedIndex],
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: darkGreen,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('No new notifications'),
                ),
              );
            },
            icon: const Icon(Icons.notifications_outlined),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: [
          _buildDashboard(),
          _buildInventory(),
          _buildOrders(),
          _buildProfile(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: darkGreen,
        unselectedItemColor: const Color(0xFF929A93),
        selectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 12,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2_outlined),
            activeIcon: Icon(Icons.inventory_2),
            label: 'Inventory',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            activeIcon: Icon(Icons.shopping_bag),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // HOME DASHBOARD
  Widget _buildDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Good Morning!',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Color(0xFF202A24),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Here is your inventory overview.',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF777F78),
            ),
          ),
          const SizedBox(height: 25),

          _sectionTitle('Inventory Overview'),
          const SizedBox(height: 15),

          Row(
            children: [
              Expanded(
                child: _buildSummaryCard(
                  'Total Products',
                  '248',
                  Icons.inventory_2_outlined,
                  const Color(0xFFE4F1E8),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSummaryCard(
                  'Categories',
                  '12',
                  Icons.category_outlined,
                  const Color(0xFFE8EDF8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildSummaryCard(
                  'Low Stock',
                  '08',
                  Icons.warning_amber_rounded,
                  const Color(0xFFFFF0DC),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSummaryCard(
                  'Stock Value',
                  'Rs. 85K',
                  Icons.currency_rupee,
                  const Color(0xFFF0E8F7),
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          _sectionTitle('Low Stock Alerts'),
          const SizedBox(height: 15),

          _buildStockItem(
            'Cotton Fabric',
            'Only 5 units left',
            Icons.checkroom_outlined,
            '5 left',
          ),
          _buildStockItem(
            'Silk Material',
            'Only 3 units left',
            Icons.layers_outlined,
            '3 left',
          ),
          _buildStockItem(
            'Packaging Boxes',
            'Only 7 units left',
            Icons.inventory_outlined,
            '7 left',
          ),

          const SizedBox(height: 20),

          _sectionTitle('Recent Activity'),
          const SizedBox(height: 15),

          _buildActivityItem(
            'New products added',
            'Cotton Fabric - 20 units',
            'Today',
            Icons.add_box_outlined,
          ),
          _buildActivityItem(
            'Stock updated',
            'Silk Material - 10 units',
            'Yesterday',
            Icons.update_outlined,
          ),
          _buildActivityItem(
            'New order received',
            'Order #ORD1024',
            '2 days ago',
            Icons.shopping_bag_outlined,
          ),
        ],
      ),
    );
  }

  // INVENTORY TAB
  Widget _buildInventory() {
    final products = [
      ['Cotton Fabric', 'Fabrics', '120', 'In Stock'],
      ['Silk Material', 'Fabrics', '3', 'Low Stock'],
      ['Packaging Boxes', 'Packaging', '7', 'Low Stock'],
      ['Linen Fabric', 'Fabrics', '85', 'In Stock'],
      ['Storage Bags', 'Accessories', '45', 'In Stock'],
      ['Wooden Buttons', 'Accessories', '0', 'Out of Stock'],
    ];

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Manage your products and stock levels.',
          style: TextStyle(
            fontSize: 13,
            color: Color(0xFF777F78),
          ),
        ),
        const SizedBox(height: 20),
        _sectionTitle('All Products (248)'),
        const SizedBox(height: 15),
        ...products.map(
          (product) => _buildProductItem(
            product[0],
            product[1],
            product[2],
            product[3],
          ),
        ),
      ],
    );
  }

  // ORDERS TAB
  Widget _buildOrders() {
    final orders = [
      ['ORD1024', 'Cotton Fabric', 'Rs. 4,500', 'Pending'],
      ['ORD1023', 'Silk Material', 'Rs. 8,000', 'Completed'],
      ['ORD1022', 'Linen Fabric', 'Rs. 3,200', 'Processing'],
      ['ORD1021', 'Storage Bags', 'Rs. 1,500', 'Completed'],
    ];

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Track and manage your shop orders.',
          style: TextStyle(
            fontSize: 13,
            color: Color(0xFF777F78),
          ),
        ),
        const SizedBox(height: 20),
        _sectionTitle('Recent Orders'),
        const SizedBox(height: 15),
        ...orders.map(
          (order) => _buildOrderItem(
            order[0],
            order[1],
            order[2],
            order[3],
          ),
        ),
      ],
    );
  }

  // PROFILE TAB
  Widget _buildProfile() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 20),
          const CircleAvatar(
            radius: 48,
            backgroundColor: Color(0xFFE4F1E8),
            child: Icon(
              Icons.person,
              size: 48,
              color: darkGreen,
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'Roshani Mehta',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w700,
              color: Color(0xFF202A24),
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Shop Administrator',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF777F78),
            ),
          ),
          const SizedBox(height: 30),

          _buildProfileOption(
            Icons.person_outline,
            'Personal Information',
          ),
          _buildProfileOption(
            Icons.store_outlined,
            'Shop Details',
          ),
          _buildProfileOption(
            Icons.notifications_outlined,
            'Notifications',
          ),
          _buildProfileOption(
            Icons.settings_outlined,
            'Settings',
          ),
          _buildProfileOption(
            Icons.help_outline,
            'Help & Support',
          ),
          _buildProfileOption(
            Icons.logout,
            'Log Out',
          ),
        ],
      ),
    );
  }

  // SUMMARY CARD
  Widget _buildSummaryCard(
    String title,
    String value,
    IconData icon,
    Color iconBackground,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFEAEFEA),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 38,
            width: 38,
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: darkGreen, size: 21),
          ),
          const SizedBox(height: 14),
          Text(
            value,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w700,
              color: Color(0xFF202A24),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF777F78),
            ),
          ),
        ],
      ),
    );
  }

  // LOW STOCK ITEM
  Widget _buildStockItem(
    String name,
    String description,
    IconData icon,
    String quantity,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEAEFEA)),
      ),
      child: Row(
        children: [
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF0DC),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: const Color(0xFFB87924)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF777F78),
                  ),
                ),
              ],
            ),
          ),
          Text(
            quantity,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Color(0xFFC17B24),
            ),
          ),
        ],
      ),
    );
  }

  // RECENT ACTIVITY ITEM
  Widget _buildActivityItem(
    String title,
    String description,
    String time,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 17),
      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFE4F1E8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: darkGreen, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF777F78),
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF777F78),
            ),
          ),
        ],
      ),
    );
  }

  // PRODUCT ITEM
  Widget _buildProductItem(
    String name,
    String category,
    String quantity,
    String status,
  ) {
    final Color statusColor = status == 'In Stock'
        ? darkGreen
        : status == 'Low Stock'
            ? const Color(0xFFC17B24)
            : Colors.red;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEAEFEA)),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Color(0xFFE4F1E8),
            child: Icon(Icons.inventory_2_outlined, color: darkGreen),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                Text(
                  category,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF777F78),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  status,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '$quantity units',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ORDER ITEM
  Widget _buildOrderItem(
    String orderId,
    String product,
    String amount,
    String status,
  ) {
    final Color statusColor = status == 'Completed'
        ? darkGreen
        : status == 'Pending'
            ? const Color(0xFFC17B24)
            : Colors.blueGrey;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEAEFEA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                orderId,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: darkGreen,
                ),
              ),
              Text(
                status,
                style: TextStyle(
                  color: statusColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            product,
            style: const TextStyle(fontSize: 13),
          ),
          const SizedBox(height: 5),
          Text(
            amount,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // PROFILE OPTION
  Widget _buildProfileOption(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: darkGreen),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: Color(0xFF929A93),
        ),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$title is not available yet')),
          );
        },
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: darkGreen,
      ),
    );
  }
}
