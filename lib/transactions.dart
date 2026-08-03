import 'package:flutter/material.dart';
 
class TransactionsPage extends StatefulWidget {
  const TransactionsPage({super.key});
 
  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}
 
class _TransactionsPageState extends State<TransactionsPage> {
 
  final List<Map<String, dynamic>> transactions = [
    {
      "title": "Salary",
      "subtitle": "July 15, 2026",
      "amount": 2500.00,
      "income": true,
      "icon": Icons.attach_money,
    },
    {
      "title": "Groceries",
      "subtitle": "Walmart",
      "amount": 84.50,
      "income": false,
      "icon": Icons.shopping_cart,
    },
    {
      "title": "Netflix",
      "subtitle": "Subscription",
      "amount": 15.49,
      "income": false,
      "icon": Icons.movie,
    },
  ];
 
  final titleController = TextEditingController();
  final amountController = TextEditingController();
 
  bool isIncome = false;
 
  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    super.dispose();
  }
 
  void addTransaction() {
    double? amount = double.tryParse(amountController.text);
 
    if (titleController.text.isEmpty || amount == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Enter a valid name and amount"),
        ),
      );
      return;
    }
 
    setState(() {
      transactions.add({
        "title": titleController.text,
        "subtitle": "Today",
        "amount": amount,
        "income": isIncome,
        "icon": isIncome ? Icons.attach_money : Icons.shopping_cart,
      });
    });
 
    titleController.clear();
    amountController.clear();
 
    setState(() {
      isIncome = false;
    });
 
    Navigator.pop(context);
  }
 
  void showAddTransaction() {
    final theme = Theme.of(context);
 
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
 
              Text(
                "Add Transaction",
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
 
              const SizedBox(height: 20),
 
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  hintText: "Transaction Name",
                  prefixIcon: Icon(
                    Icons.edit,
                    color: Colors.greenAccent,
                  ),
                ),
              ),
 
              const SizedBox(height: 15),
 
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: "Amount",
                  prefixIcon: Icon(
                    Icons.attach_money,
                    color: Colors.greenAccent,
                  ),
                ),
              ),
 
              SwitchListTile(
                title: const Text("Income"),
                value: isIncome,
                activeColor: Colors.greenAccent,
                onChanged: (value) {
                  setState(() {
                    isIncome = value;
                  });
                },
              ),
 
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.greenAccent,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: addTransaction,
                  child: const Text(
                    "ADD TRANSACTION",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
 
            ],
          ),
        );
      },
    );
  }
 
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
 
    return Scaffold(
      appBar: AppBar(
        title: const Text("Transactions"),
        centerTitle: true,
      ),
 
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: transactions.length,
        itemBuilder: (context, index) {
          final item = transactions[index];
 
          return Dismissible(
            key: Key(index.toString()),
 
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 30),
              color: Colors.red,
              child: const Icon(Icons.delete, color: Colors.white),
            ),
 
            onDismissed: (direction) {
              setState(() {
                transactions.removeAt(index);
              });
            },
 
            child: Card(
              margin: const EdgeInsets.only(bottom: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
 
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.greenAccent,
                  child: Icon(item["icon"], color: Colors.black),
                ),
 
                title: Text(
                  item["title"],
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
 
                subtitle: Text(
                  item["subtitle"],
                  style: theme.textTheme.bodyMedium,
                ),
 
                trailing: Text(
                  item["income"]
                      ? "+ \$${item["amount"].toStringAsFixed(2)}"
                      : "- \$${item["amount"].toStringAsFixed(2)}",
                  style: TextStyle(
                    color: item["income"] ? Colors.greenAccent : Colors.redAccent,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        },
      ),
 
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.greenAccent,
        foregroundColor: Colors.black,
        onPressed: showAddTransaction,
        child: const Icon(Icons.add),
      ),
    );
  }
}
 