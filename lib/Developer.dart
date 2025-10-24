import 'package:flutter/material.dart';
import 'package:midterm_mo/Home.dart';

class DeveloperPage extends StatelessWidget {
  const DeveloperPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Developer 💚'),
        backgroundColor: Colors.green,
      ),
      drawer: AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.green.shade100,
              child: ClipOval(
                child: Image.asset(
                  'Asset/7.jpg',
                  width: 350,
                  height: 350,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 15),
            Center(),
            const Text(
              'Ms: Monee Syhalath🌿',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Student at Lao-Top College',
              style: TextStyle(
                fontSize: 16,
                color: Color.fromARGB(255, 2, 44, 4),
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Class:Com3'
              'IT',
              style: TextStyle(
                fontSize: 16,
                color: Color.fromARGB(255, 2, 44, 4),
              ),
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.center, // ໃຫ້ຢູ່ກາງໜ້າ
              children: [
                const Icon(
                  Icons.phone,
                  color: Color.fromARGB(255, 2, 44, 4),
                  size: 20,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Tel: 020 92641153',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 2, 44, 4),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.center, // ໃຫ້ຢູ່ກາງໜ້າ
              children: [
                const Icon(
                  Icons.mail,
                  color: Color.fromARGB(255, 2, 44, 4),
                  size: 20,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Email: monysyhalath@gmail.com',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 2, 44, 4),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.center, // ໃຫ້ຢູ່ກາງໜ້າ
              children: [
                const Icon(
                  Icons.card_membership,
                  color: Color.fromARGB(255, 2, 44, 4),
                  size: 20,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Student card: 10009584',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 2, 44, 4),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            const Text(
              'New Flutter Developer',
              style: TextStyle(
                fontSize: 16,
                color: Color.fromARGB(255, 158, 158, 158),
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'New developers who want to develop better applications. '
              'Love to learn new things. 💚🌿',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}
