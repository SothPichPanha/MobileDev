import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, c) {
          if (c.maxWidth < 600) {
            return ListView(
              padding: EdgeInsets.all(16),
              children: [
                profileHeader(),
                SizedBox(height: 16),
                sectionTitle("Personal Info"),
                infoCard(),
                SizedBox(height: 16),
                sectionTitle("Settings"),
                settingsCard(),
                SizedBox(height: 16),
                sectionTitle("Actions"),
                actionCard(),
              ],
            );
          } else {
            
            return Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: profileHeader()),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      children: [
                        sectionTitle("Personal Info"),
                        infoCard(),
                        SizedBox(height: 16),
                        sectionTitle("Settings"),
                        settingsCard(),
                        SizedBox(height: 16),
                        sectionTitle("Actions"),
                        actionCard(),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
 
  Widget profileHeader() => Card(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)),
        elevation: 3,
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              CircleAvatar(
                radius: 45,
                backgroundColor: Colors.blue.shade100,
                child: Icon(Icons.person, size: 50, color: Colors.blue),
              ),
              SizedBox(height: 10),
              Text(
                "User Name",
                style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text(
                "Flutter Developer",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      );


        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          title,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      );

  Widget infoCard() => Card(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            ListTile(
              leading: Icon(Icons.email),
              title: Text("Email"),
              subtitle: Text("user@email.com"),
            ),
            Divider(height: 1),
            ListTile(
              leading: Icon(Icons.phone),
              title: Text("Phone"),
              subtitle: Text("012345678"),
            ),
          ],
        ),
      );

  Widget settingsCard() => Card(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            ListTile(
              leading: Icon(Icons.lock),
              title: Text("Change Password"),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
            Divider(height: 1),
            ListTile(
              leading: Icon(Icons.language),
              title: Text("Language"),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          ],
        ),
      );

  Widget actionCard() => Card(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text("Logout"),
              onTap: () {},
            ),
          ],
        ),
      );
}