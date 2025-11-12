import 'package:flutter/material.dart';
import 'apply_loan_screen.dart';
import 'loan_details_screen.dart';
import 'help_center_screen.dart';
import 'settings_screen.dart';

class DashboardScreen extends StatelessWidget {
  final double loanAmount = 50000;
  final double remainingAmount = 40000;

  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double repaymentProgress = 1 - (remainingAmount / loanAmount);

    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        actions: [
          IconButton(
            icon: Icon(Icons.account_circle),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Current Loan", style: Theme.of(context).textTheme.headlineMedium),
            SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(0xFFE3F2FD),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Amount: KES 50,000", style: TextStyle(fontSize: 16)),
                  Text("Status: Approved", style: TextStyle(color: Colors.green)),
                  Text("Next Payment: 10 Sep 2024"),
                  SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: repaymentProgress,
                    backgroundColor: Colors.grey[300],
                    color: Color(0xFF0D47A1),
                  ),
                  SizedBox(height: 4),
                  Text("Repayment Progress: ${(repaymentProgress * 100).toStringAsFixed(0)}%"),
                ],
              ),
            ),

            SizedBox(height: 20),
            Text("Quick Actions", style: Theme.of(context).textTheme.headlineMedium),
            SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ApplyLoanScreen())),
                  child: Text("Apply for Loan"),
                ),
                ElevatedButton(
                  onPressed: () {},
                  child: Text("Make Payment"),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LoanDetailsScreen())),
                  child: Text("View Details"),
                ),
              ],
            ),

            SizedBox(height: 30),
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Recent Activity", style: Theme.of(context).textTheme.headlineMedium),
            ),
            SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Payment: KES 10,000 on 10 Aug 2024"),
                  Text("Loan Approved: KES 50,000 on 10 Aug 2024"),
                ],
              ),
            ),

            SizedBox(height: 30),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(0xFFF1F8E9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text("Credit Score Estimate", style: Theme.of(context).textTheme.headlineMedium),
                  SizedBox(height: 10),
                  Text("Your estimated score: 720 (Good)", style: TextStyle(fontSize: 16)),
                ],
              ),
            ),

            SizedBox(height: 30),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(Icons.notifications_active, color: Colors.orange),
                  SizedBox(width: 10),
                  Expanded(child: Text("Reminder: Your next payment is due on 10 Sep 2024")),
                ],
              ),
            ),

            SizedBox(height: 30),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(0xFFD1C4E9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text("Special Offer!", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Text("Apply now and get 2% off your interest rate for education loans."),
                ],
              ),
            ),

            SizedBox(height: 30),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(0xFFB2EBF2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Financial Tip", style: Theme.of(context).textTheme.headlineMedium),
                  SizedBox(height: 6),
                  Text("Set aside 10% of your income for loan repayments to stay on track."),
                ],
              ),
            ),

            SizedBox(height: 30),
            TextButton.icon(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => HelpCenterScreen()));
              },
              icon: Icon(Icons.help_outline),
              label: Text("Need help? Visit our Help Center"),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Apply"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"), // ✅ Added
        ],
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => ApplyLoanScreen()));
          } else if (index == 2) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => LoanDetailsScreen()));
          } else if (index == 3) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsScreen())); // ✅ Added
          }
        },
      ),
    );
  }
}
