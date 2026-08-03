import 'package:flutter/material.dart';
 
class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});
 
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
 
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Monthly Report",
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
 
            const SizedBox(height: 8),
 
            Text(
              "August 2026",
              style: theme.textTheme.bodyMedium?.copyWith(fontSize: 18),
            ),
 
            const SizedBox(height: 25),
 
            // Gradient summary card stays brand-green in both modes.
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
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
                    "Net Savings",
                    style: TextStyle(color: Colors.black54, fontSize: 16),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "\$2,245.50",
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
 
            Row(
              children: [
                Expanded(
                  child: reportCard(
                    context,
                    "Income",
                    "\$3,650",
                    Icons.trending_up,
                    Colors.greenAccent,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: reportCard(
                    context,
                    "Expenses",
                    "\$1,404",
                    Icons.trending_down,
                    Colors.redAccent,
                  ),
                ),
              ],
            ),
 
            const SizedBox(height: 35),
 
            Text(
              "Spending Categories",
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
 
            const SizedBox(height: 15),
 
            categoryTile(context, "Food & Dining", "\$0", Icons.restaurant, Colors.orange),
            categoryTile(context, "Transportation", "\$0", Icons.directions_car, Colors.blue),
            categoryTile(context, "Shopping", "\$0", Icons.shopping_bag, Colors.purple),
            categoryTile(context, "Bills", "\$0", Icons.receipt_long, Colors.redAccent),
            categoryTile(context, "Entertainment", "\$201.00", Icons.movie, Colors.teal),
 
            const SizedBox(height: 35),
 
            Text(
              "Savings Rate",
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
 
            const SizedBox(height: 15),
 
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: LinearProgressIndicator(
                value: 0.61,
                minHeight: 14,
                backgroundColor: theme.dividerColor,
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.greenAccent),
              ),
            ),
 
            const SizedBox(height: 10),
 
            const Center(
              child: Text(
                "61% Saved This Month",
                style: TextStyle(
                  color: Colors.greenAccent,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
 
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
 
  static Widget reportCard(
    BuildContext context,
    String title,
    String amount,
    IconData icon,
    Color color,
  ) {
    final theme = Theme.of(context);
 
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 35),
          const SizedBox(height: 10),
          Text(title, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 5),
          Text(
            amount,
            style: TextStyle(
              color: color,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
 
  static Widget categoryTile(
    BuildContext context,
    String title,
    String amount,
    IconData icon,
    Color color,
  ) {
    final theme = Theme.of(context);
 
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.black),
        ),
        title: Text(title, style: theme.textTheme.bodyLarge),
        trailing: Text(
          amount,
          style: const TextStyle(
            color: Colors.redAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
 