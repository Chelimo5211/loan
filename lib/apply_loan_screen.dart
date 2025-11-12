import 'package:flutter/material.dart';

class ApplyLoanScreen extends StatefulWidget {
  const ApplyLoanScreen({super.key});

  @override
  _ApplyLoanScreenState createState() => _ApplyLoanScreenState();
}

class _ApplyLoanScreenState extends State<ApplyLoanScreen> {
  final amountController = TextEditingController();
  String purpose = "Education";
  String duration = "12 months";
  String terms = "5% p.a.";

  void submitLoan() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Loan application submitted")),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Apply for Loan")),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Loan Application", style: Theme.of(context).textTheme.headlineMedium),
            SizedBox(height: 20),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Loan Amount"),
            ),
            SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: purpose,
              items: ["Education", "Business", "Medical", "Other"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) => setState(() => purpose = val!),
              decoration: InputDecoration(labelText: "Loan Purpose"),
            ),
            SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: duration,
              items: ["6 months", "12 months", "18 months"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) => setState(() => duration = val!),
              decoration: InputDecoration(labelText: "Duration"),
            ),
            SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: terms,
              items: ["5% p.a.", "10% p.a.", "15% p.a."]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) => setState(() => terms = val!),
              decoration: InputDecoration(labelText: "Loan Terms"),
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: submitLoan,
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF0D47A1),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
