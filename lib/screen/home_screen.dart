import 'package:flutter/material.dart';
import '../widget/atm_card.dart';
import '../widget/transaction_item.dart';
import '../models/transaction.dart';
import '../widget/grid_menu_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = [
      TransactionModel('Coffee Shop', '-Rp35.000', 'Food'),
      TransactionModel('Grab Ride', '-Rp25.000', 'Travel'),
      TransactionModel('Gym Membership', '-Rp150.000', 'Health'),
      TransactionModel('Movie Ticket', '-Rp60.000', 'Event'),
      TransactionModel('Salary', '+Rp5.000.000', 'Income'),
    ];

    return Scaffold(
      backgroundColor: Colors.lightBlue[50],
      appBar: AppBar(
        title: const Text(
          'Finance Mate',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.blueAccent,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFB3E5FC), Color(0xFFE1F5FE)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ===== Greeting Section =====
              const Text(
                'Welcome back, Ariel 👋',
                style: TextStyle(fontSize: 18, color: Colors.black54),
              ),
              const SizedBox(height: 4),
              const Text(
                'Your Balance Overview',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // ===== ATM Cards (Horizontal scroll) =====
              SizedBox(
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    AtmCard(
                      bankName: 'Bank A',
                      cardNumber: '**** 2345',
                      balance: 'Rp12.500.000',
                      color1: Color(0xFF42A5F5),
                      color2: Color(0xFF1976D2),
                    ),
                    AtmCard(
                      bankName: 'Bank B',
                      cardNumber: '**** 8765',
                      balance: 'Rp5.350.000',
                      color1: Color(0xFF29B6F6),
                      color2: Color(0xFF0288D1),
                    ),
                    AtmCard(
                      bankName: 'Bank C',
                      cardNumber: '**** 4455',
                      balance: 'Rp8.250.000',
                      color1: Color(0xFF00BCD4),
                      color2: Color(0xFF0097A7),
                    ),
                    AtmCard(
                      bankName: 'Bank D',
                      cardNumber: '**** 9988',
                      balance: 'Rp3.700.000',
                      color1: Color(0xFF4FC3F7),
                      color2: Color(0xFF0277BD),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // ===== Quick Menu =====
              const Text(
                'Quick Access',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                physics: const NeverScrollableScrollPhysics(),
                children: const [
                  GridMenuItem(icon: Icons.health_and_safety, label: 'Health'),
                  GridMenuItem(icon: Icons.travel_explore, label: 'Travel'),
                  GridMenuItem(icon: Icons.fastfood, label: 'Food'),
                  GridMenuItem(icon: Icons.event, label: 'Event'),
                ],
              ),

              const SizedBox(height: 28),

              // ===== Transaction Section =====
              const Text(
                'Recent Transactions',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(8),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    return TransactionItem(transaction: transactions[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---- Optional: Ubah style icon grid a
