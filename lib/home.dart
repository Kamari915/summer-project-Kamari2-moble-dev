import 'package:flutter/material.dart';
 
import 'transactions.dart';
import 'reports.dart';
import 'profile.dart';
 
 
class HomePage extends StatefulWidget {
  const HomePage({super.key});
 
  @override
  State<HomePage> createState() => _HomePageState();
}
 
class _HomePageState extends State<HomePage> {
 
  int _selectedIndex = 0;
 
  late final List<Widget> _pages;
 
  @override
  void initState() {
    super.initState();
 
    _pages = [
      HomeDashboard(
        onReportsTap: () {
          setState(() {
            _selectedIndex = 2;
          });
        },
      ),
      const TransactionsPage(),
      const ReportsPage(),
      const ProfilePage(),
    ];
  }
 
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
 
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
 
      // Colors now come from bottomNavigationBarTheme in theme.dart,
      // so this automatically follows light/dark mode. The outline is
      // added here since BottomNavigationBarThemeData has no border option.
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: isDark ? Colors.white : Colors.black,
              width: 1,
            ),
          ),
        ),
        child: BottomNavigationBar(
        currentIndex: _selectedIndex,
 
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
 
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: "Transactions",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "Reports",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
        ),
      ),
    );
  }
}
 
 
class HomeDashboard extends StatelessWidget {
 
  final VoidCallback onReportsTap;
 
  const HomeDashboard({
    super.key,
    required this.onReportsTap,
  });
 
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
 
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("ExpenseFlow"),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications),
          ),
        ],
      ),
 
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
 
            Text(
              "Welcome Back 👋",
              style: theme.textTheme.bodyMedium?.copyWith(fontSize: 18),
            ),
 
            const SizedBox(height: 8),
 
            Text(
              "Your Dashboard",
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
 
            const SizedBox(height: 25),
 
            // Balance card keeps its green gradient in both modes -
            // it's a brand accent, so text on it stays black for contrast.
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF00C853),
                    Colors.greenAccent,
                  ],
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Total Balance",
                    style: TextStyle(color: Colors.black54),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "\$0.00",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
 
            const SizedBox(height: 30),
 
            Text(
              "Quick Actions",
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
 
            const SizedBox(height: 20),
 
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
 
                ActionButton(
                  icon: Icons.add,
                  text: "Income",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TransactionsPage(),
                      ),
                    );
                  },
                ),
 
                ActionButton(
                  icon: Icons.remove,
                  text: "Expense",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TransactionsPage(),
                      ),
                    );
                  },
                ),
 
                ActionButton(
                  icon: Icons.bar_chart,
                  text: "Reports",
                  onTap: onReportsTap,
                ),
 
                ActionButton(
                  icon: Icons.account_balance_wallet,
                  text: "Wallet",
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text("Wallet"),
                        content: const Text(
                          "Your current balance:\n\n\$0.00",
                          style: TextStyle(
                            color: Colors.greenAccent,
                            fontSize: 18,
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text(
                              "Close",
                              style: TextStyle(color: Colors.greenAccent),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
 
              ],
            ),
 
            const SizedBox(height: 35),
 
            Text(
              "Recent Transactions",
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
 
            const SizedBox(height: 15),
 
            const TransactionTile(
              icon: Icons.info_outline,
              title: "No transactions yet",
              amount: "\$0.00",
              color: Colors.greenAccent,
            ),
 
          ],
        ),
      ),
    );
  }
}
 
 
class ActionButton extends StatelessWidget {
 
  final IconData icon;
  final String text;
  final VoidCallback onTap;
 
  const ActionButton({
    super.key,
    required this.icon,
    required this.text,
    required this.onTap,
  });
 
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.greenAccent,
            child: Icon(
              icon,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            text,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}
 
 
class TransactionTile extends StatelessWidget {
 
  final IconData icon;
  final String title;
  final String amount;
  final Color color;
 
  const TransactionTile({
    super.key,
    required this.icon,
    required this.title,
    required this.amount,
    required this.color,
  });
 
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(
            icon,
            color: Colors.black,
          ),
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        trailing: Text(
          amount,
          style: const TextStyle(
            color: Colors.greenAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
 