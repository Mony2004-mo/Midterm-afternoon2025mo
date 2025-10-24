import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.green),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.green.shade100,
                  child: ClipOval(
                    child: Image.asset(
                      'Asset/7.jpg',
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Monee App 🌿',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: Colors.green),
            title: const Text('Home'),
            onTap: () => Navigator.pushNamed(context, '/'),
          ),
          ListTile(
            leading: const Icon(Icons.shop, color: Colors.green),
            title: const Text('Products'),
            onTap: () => Navigator.pushNamed(context, '/product'),
          ),
          ListTile(
            leading: const Icon(Icons.developer_mode, color: Colors.green),
            title: const Text('Developer'),
            onTap: () => Navigator.pushNamed(context, '/developer'),
          ),
        ],
      ),
    );
  }
}

// ======================= HomePage =======================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4, // 🟢 จำนวนเมนู
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Monee 💚 Home'),
          backgroundColor: Colors.green,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.shop), text: 'Product'),
              Tab(icon: Icon(Icons.developer_mode), text: 'Developer'),
              Tab(icon: Icon(Icons.contact_phone), text: 'Contact'),
            ],
          ),
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: Colors.green),
                child: Center(
                  child: Text(
                    'Monee App 🌿',
                    style: TextStyle(color: Colors.white, fontSize: 22),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.home, color: Colors.green),
                title: const Text('Home'),
                onTap: () {
                  Navigator.pushNamed(context, '/');
                },
              ),
              ListTile(
                leading: const Icon(Icons.shop, color: Colors.green),
                title: const Text('Products'),
                onTap: () {
                  Navigator.pushNamed(context, '/product');
                },
              ),
              ListTile(
                leading: const Icon(Icons.developer_mode, color: Colors.green),
                title: const Text('Developer'),
                onTap: () {
                  Navigator.pushNamed(context, '/developer');
                },
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            // 🏠 หน้าแรก
            Center(
              child: Text(
                'Welcome to Monee App 💚',
                style: TextStyle(fontSize: 20, color: Colors.green),
              ),
            ),

            // 🛒 หน้า Product
            Center(
              child: Text(
                'ໜ້າ Product ສະແດງລາຍການສິນຄ້າ ກະລຸນາກົດແຖບເມນູ 🌿',
                style: TextStyle(fontSize: 18, color: Colors.green),
              ),
            ),

            // 👩🏻‍💻 หน้า Developer
            Center(
              child: Text(
                'ຂໍ້ມູນ Developer ກະລຸນາກົດແຖບເມນູ💻',
                style: TextStyle(fontSize: 18, color: Colors.green),
              ),
            ),

            // ☎️ หน้า Contact
            Center(
              child: Text(
                'ຕິດຕໍ່ Monee ກະລຸນາກົດແຖບເມນູ📞',
                style: TextStyle(fontSize: 18, color: Colors.green),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
