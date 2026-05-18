import 'package:flutter/material.dart';

void main() {
  runApp(const TaskTogetherApp());
}

class TaskTogetherApp extends StatelessWidget {
  const TaskTogetherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SettingsPage(),
    );
  }
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool hideCurrent = true;
  bool hideNew = true;
  bool hideConfirm = true;

  bool emailNotif = true;
  bool pushNotif = true;

  final currentController = TextEditingController();
  final newController = TextEditingController();
  final confirmController = TextEditingController();

  void showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Container(
            width: 420,
            padding: const EdgeInsets.all(35),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 90,
                  height: 90,
                  decoration: const BoxDecoration(
                    color: Color(0xffe7fbf8),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check,
                    size: 45,
                    color: Color(0xff16c6b0),
                  ),
                ),
                const SizedBox(height: 25),
                const Text(
                  "Success",
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  "Your password has been successfully\nupdated.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "OK",
                      style: TextStyle(
                        color: Color(0xff16c6b0),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget passwordField({
    required String label,
    required String hint,
    required bool obscure,
    required VoidCallback toggle,
    required TextEditingController controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 15),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscure,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            suffixIcon: IconButton(
              icon: Icon(
                obscure
                    ? Icons.visibility_off
                    : Icons.visibility,
                color: Colors.grey,
              ),
              onPressed: toggle,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide:
                  const BorderSide(color: Color(0xffd9d9d9)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide:
                  const BorderSide(color: Color(0xffd9d9d9)),
            ),
          ),
        ),
      ],
    );
  }

  Widget settingRow(
    IconData icon,
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Row(
        children: [
          Icon(
            icon,
            size: 34,
            color: const Color(0xff16c6b0),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            activeColor: const Color(0xff16c6b0),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget simpleRow(
    IconData icon,
    String title,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Row(
        children: [
          Icon(
            icon,
            size: 34,
            color: const Color(0xff16c6b0),
          ),
          const SizedBox(width: 18),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8f8f8),
      body: Row(
        children: [
          const Sidebar(),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(40),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Settings",
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "SECURITY",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 20),

                  passwordField(
                    label: "Current Password",
                    hint: "Enter current password",
                    obscure: hideCurrent,
                    controller: currentController,
                    toggle: () {
                      setState(() {
                        hideCurrent = !hideCurrent;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  passwordField(
                    label: "New Password",
                    hint: "Enter new password",
                    obscure: hideNew,
                    controller: newController,
                    toggle: () {
                      setState(() {
                        hideNew = !hideNew;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  passwordField(
                    label: "Confirm New Password",
                    hint: "Confirm new password",
                    obscure: hideConfirm,
                    controller: confirmController,
                    toggle: () {
                      setState(() {
                        hideConfirm = !hideConfirm;
                      });
                    },
                  ),

                  const SizedBox(height: 30),

                  Center(
  child: SizedBox(
    width: 420,
    height: 50,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      onPressed: showSuccessDialog,
      child: const Text(
        "Update Password",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  ),
),

                  const SizedBox(height: 50),

                  const Text(
                    "Notification",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  settingRow(
                    Icons.mail_outline,
                    "Email Notifications",
                    "Stay updated via email",
                    emailNotif,
                    (val) {
                      setState(() {
                        emailNotif = val;
                      });
                    },
                  ),

                  settingRow(
                    Icons.notifications_none,
                    "Push Notifications",
                    "Real-time alerts for tasks",
                    pushNotif,
                    (val) {
                      setState(() {
                        pushNotif = val;
                      });
                    },
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    "Privacy & Support",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  simpleRow(
                    Icons.shield_outlined,
                    "Privacy Policy",
                  ),

                  simpleRow(
                    Icons.description_outlined,
                    "Terms of Service",
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      color: Colors.white,
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              "TASK\nTOGETHER",
              style: TextStyle(
                color: Color(0xff16c6b0),
                fontWeight: FontWeight.bold,
                fontSize: 28,
              ),
            ),
            
            const SizedBox(height: 30),
            
            menuItem( Icons.dashboard_outlined, "Dashboard", ),
           
            const SizedBox(height: 20),
           
            sectionTitle("PERSONAL"),
            menuItem( Icons.person_outline, "Profile", ),
           
            const SizedBox(height: 20),
          
            sectionTitle( "TEAM MANAGEMENT"),
            menuItem( Icons.group_outlined, "Team Members", ),
            menuItem( Icons.check_circle_outline, "Tasks",),
            menuItem(  Icons.layers_outlined, "My Teams", ),
            menuItem( Icons.message_outlined, "Messages", ),
            menuItem(  Icons.add_box_outlined, "Create Task", ),
            
            const SizedBox(height: 20),
          
            sectionTitle("UPDATES"),
            menuItem( Icons.notifications_none, "Notification", ),

            const SizedBox(height: 20),
            sectionTitle("APPROVAL"),
            menuItem( Icons.more_horiz, "Pending Approval", ),

        
            const SizedBox(height: 20),
           
            sectionTitle("MONITORING"),
            menuItem( Icons.bar_chart, "Report & Analytics", ),
            menuItem( Icons.insert_chart_outlined, "Activity Logs", ),
            
            const SizedBox(height: 20),
            sectionTitle("SYSTEM"),
            menuItem( Icons.settings, "Settings",  selected: true, ),
            const Row(
              children: [
                Icon(
                  Icons.logout,
                  color: Colors.red,
                  size: 18,
                ),
                SizedBox(width: 10),
                Text(
                  "Logout",
                  style: TextStyle(
                    color: Colors.red,
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  static Widget sectionTitle(
      String title) {
    return Padding(
      padding:
          const EdgeInsets.only(
              bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 11,
          fontWeight:
              FontWeight.bold,
        ),
      ),
    );
  }

  static Widget menuItem(
    IconData icon,
    String title, {
    bool selected = false,
  }) {
    return HoverTile(
      child: Container(
        padding:
            const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 12,
        ),
        decoration: BoxDecoration(
          color: selected
              ? const Color(
                  0xffe7fbf8)
              : Colors.transparent,
          borderRadius:
              BorderRadius.circular(
                  8),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color:
                  Colors.grey[700],
            ),
            const SizedBox(
                width: 10),
            Text(
              title,
              style:
                  const TextStyle(
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HoverTile extends StatefulWidget {
  final Widget child;

  const HoverTile({
    super.key,
    required this.child,
  });

  @override
  State<HoverTile> createState() =>
      _HoverTileState();
}

class _HoverTileState
    extends State<HoverTile> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() {
          hover = true;
        });
      },
      onExit: (_) {
        setState(() {
          hover = false;
        });
      },
      child: AnimatedContainer(
        duration:
            const Duration(
                milliseconds: 150),
        decoration: BoxDecoration(
          color: hover
              ? const Color(
                  0xfff2fdfb)
              : Colors.transparent,
          borderRadius:
              BorderRadius.circular(
                  8),
        ),
        child: widget.child,
      ),
    );
  }
}
