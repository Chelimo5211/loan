import 'package:flutter/material.dart';

class LoanDetailsScreen extends StatelessWidget {
  const LoanDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Loan Details")),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            // Centered green check icon
            Icon(Icons.check_circle, size: 80, color: Color.fromARGB(255, 41, 184, 53)),
            SizedBox(height: 10),
            Text(
              "Approved",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),

            // Loan Details Card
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
                  Text("Details", style: Theme.of(context).textTheme.headlineMedium),
                  SizedBox(height: 10),
                  Text("Amount: KES 50,000", style: TextStyle(fontSize: 16)),
                  Text("Interest: 5% p.a.", style: TextStyle(fontSize: 16)),
                  Text("Duration: 12 months", style: TextStyle(fontSize: 16)),
                ],
              ),
            ),
            SizedBox(height: 20),

            // Payments Section
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Payments", style: Theme.of(context).textTheme.headlineMedium),
                  SizedBox(height: 10),
                  Text("Next Payment: 10 Sep 2024", style: TextStyle(fontSize: 16)),
                  Text("Remaining: KES 40,000", style: TextStyle(fontSize: 16)),
                ],
              ),
            ),
            SizedBox(height: 30),

            // Make Payment Button
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF0D47A1),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: Text("Make Payment", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
