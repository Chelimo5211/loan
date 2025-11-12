import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  void _launchEmail(String email) async {
    final Uri emailUri = Uri(scheme: 'mailto', path: email);
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    }
  }

  void _launchWhatsApp(String phone) async {
    final Uri whatsappUri = Uri.parse("https://wa.me/$phone");
    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri);
    }
  }

  void _launchSMS(String phone) async {
    final Uri smsUri = Uri(scheme: 'sms', path: phone);
    if (await canLaunchUrl(smsUri)) {
      await launchUrl(smsUri);
    }
  }

  void _showPhoneOptions(BuildContext context, String phone) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: Icon(Icons.sms),
            title: Text("Send SMS"),
            onTap: () {
              Navigator.pop(context);
              _launchSMS(phone);
            },
          ),
          ListTile(
            leading: Icon(Icons.wallet),
            title: Text("Open in WhatsApp"),
            onTap: () {
              Navigator.pop(context);
              _launchWhatsApp(phone);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const email = "moseschelimo2000@gmail.com";
    const phoneDisplay = "0705 840 363";
    const phoneRaw = "254705840363"; // For WhatsApp/SMS

    return Scaffold(
      appBar: AppBar(title: Text("Help Center")),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Contact Our HR", style: Theme.of(context).textTheme.headlineMedium),
            SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.person, color: Colors.blue),
                SizedBox(width: 10),
                Text("Moses Chelimo", style: TextStyle(fontSize: 16)),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.email, color: Colors.blue),
                SizedBox(width: 10),
                GestureDetector(
                  onTap: () => _launchEmail(email),
                  child: Text(
                    email,
                    style: TextStyle(fontSize: 16, color: Colors.blue, decoration: TextDecoration.underline),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.phone, color: Colors.blue),
                SizedBox(width: 10),
                GestureDetector(
                  onTap: () => _showPhoneOptions(context, phoneRaw),
                  child: Text(
                    phoneDisplay,
                    style: TextStyle(fontSize: 16, color: Colors.blue, decoration: TextDecoration.underline),
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/kiprooopp.jpg',
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            SizedBox(height: 20),
            Text("Support Hours", style: Theme.of(context).textTheme.headlineMedium),
            SizedBox(height: 10),
            Text("Monday to Friday: 9:00 AM – 5:00 PM"),
            Text("Saturday: 10:00 AM – 2:00 PM"),
            SizedBox(height: 30),
            Text("Location", style: Theme.of(context).textTheme.headlineMedium),
            SizedBox(height: 10),
            Text("CRA Group Office, Nairobi, Kenya"),
            SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                // Future: open feedback form or email intent
              },
              icon: Icon(Icons.feedback),
              label: Text("Send Feedback"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF0D47A1),
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
