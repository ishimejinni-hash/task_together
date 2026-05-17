import 'package:flutter/material.dart';

void main() {
  runApp(const TaskTogetherApp());
}

class TaskTogetherApp extends StatelessWidget {
  const TaskTogetherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TaskTogether',
      home: const NotificationPage(),
    );
  }
}

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() =>
      _NotificationPageState();
}

class _NotificationPageState
    extends State<NotificationPage> {
  String selectedTab = "All";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffafafa),
      body: Row(
        children: [
          const Sidebar(),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
                vertical: 30,
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  const Text(  "Notification",
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff101828),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(  "Stay on top of your current responsibilities.",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 30),
                  Row(
                    children: [
                      buildTab("All"),
                      buildTab("Overdue"),
                      buildTab("Assigned"),
                      buildTab("Update"),
                      buildTab("Deadline"),
                    ],
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "Mark as read",
                    style: TextStyle(
                      color: Color(0xff16c6b0),
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Expanded(
                    child: ListView(
                      children: const [
                        NotificationCard(
                          title: "New Task Assigned : System Flowchart",
                          subtitle:   "Assigned to: Team Leader - Trisha Mae Mabini",
                          time: "2 HOURS AGO",
                          priority: "Low Priority",
                          priorityColor:  Color(0xffDDF7EC),
                          textColor: Color(0xff12A150),
                          cardColor:  Color(0xffDFF4FF),
                        ),

                        SizedBox(height: 20),

                        NotificationCard(
                          title:  "Due Tomorrow : Research Design",
                          subtitle:  "Assigned by the System",
                          time: "18 HOURS AGO",
                          priority: "High Priority",
                          priorityColor: Color(0xffFFE3EF),
                          textColor: Color(0xffE31C79),
                          cardColor:  Color(0xffFFF1F7),
                        ),

                        SizedBox(height: 20),

                        NotificationCard(
                          title: "Update : The Status has been change in Progress",
                          subtitle: "by Tristan Liwanag",
                          time: "2 HOURS AGO",
                          priority: "Medium Priority",
                          priorityColor:  Color(0xffFFF1E6),
                          textColor:  Color(0xffF25C05),
                          cardColor:  Color(0xffE7FBF8),
                        ),

                        SizedBox(height: 20),

                        NotificationCard(
                          title: "Overdue : Reminder that this task is now overdue.",
                          subtitle: "Assigned by system",
                          time: "11 HOURS AGO",
                          priority:  "High Priority",
                          priorityColor:   Color(0xffFFE3EF),
                          textColor: Color(0xffE31C79),
                          cardColor:  Color(0xffFFF1F7),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTab(String text) {
    bool active = selectedTab == text;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = text;
        });
      },
      child: Padding(
        padding:
            const EdgeInsets.only(right: 35),
        child: Column(
          children: [
            Text(
              text,
              style: TextStyle(
                color: active
                    ? const Color(
                        0xff16c6b0)
                    : Colors.grey,
                fontWeight:
                    FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            AnimatedContainer(
              duration: const Duration(
                  milliseconds: 200),
              width: 70,
              height: 2,
              color: active
                  ? const Color(
                      0xff16c6b0)
                  : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;
  final String priority;
  final Color priorityColor;
  final Color textColor;
  final Color cardColor;

  const NotificationCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.priority,
    required this.priorityColor,
    required this.textColor,
    required this.cardColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      padding:
          const EdgeInsets.symmetric(
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(16),
        border: Border.all(
          color:
              const Color(0xffe7e7e7),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius:
                  BorderRadius.circular(
                      12),
            ),
          ),

          const SizedBox(width: 20),

          Expanded(
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment
                      .center,
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
              children: [
                Text(
                  title,
                  style:
                      const TextStyle(
                    fontWeight:
                        FontWeight
                            .w600,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(
                    height: 4),

                Text(
                  subtitle,
                  style:
                      const TextStyle(
                    color:
                        Colors.grey,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(
                    height: 4),

                Text(
                  time,
                  style:
                      const TextStyle(
                    color:
                        Colors.grey,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding:
                const EdgeInsets
                    .symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            decoration:
                BoxDecoration(
              color:
                  priorityColor,
              borderRadius:
                  BorderRadius
                      .circular(
                          20),
            ),
            child: Text(
              priority,
              style: TextStyle(
                color:
                    textColor,
                fontWeight:
                    FontWeight
                        .w600,
                fontSize: 12,
              ),
            ),
          ),

          const SizedBox(width: 12),

          const CircleAvatar(
            radius: 5,
            backgroundColor:
                Color(0xff16c6b0),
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
      child: Column (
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

          sectionTitle("TEAM MANAGEMENT"),
          menuItem( Icons.group_outlined, "Team Members", ),
          menuItem( Icons.check_circle_outline, "Tasks", ),
          menuItem( Icons.layers_outlined, "My Teams", ),
          menuItem( Icons.message_outlined, "Messages", ),
          menuItem( Icons.add_box_outlined, "Create Task", ),

          const SizedBox(height: 20),

          sectionTitle("UPDATES"),
          menuItem( Icons.notifications_none, "Notification", selected: true,  ),

          const SizedBox(height: 20),

          sectionTitle("APPROVAL"),
          menuItem( Icons.more_horiz, "Pending Approval", ),

          const SizedBox(height: 20),

          sectionTitle("MONITORING"),
          menuItem( Icons.bar_chart, "Report & Analytics", ),
          menuItem( Icons.insert_chart_outlined, "Activity Logs", ),

          const SizedBox(height: 20),
         
          sectionTitle("SYSTEM"),
          menuItem( Icons.settings, "Settings", ),

          const Row(
            children: [
              Icon(
                Icons.logout,
                color: Colors.red,
                size: 18,
              ),
              SizedBox(width: 8),
              Text(
                "Logout",
                style: TextStyle(
                  color: Colors.red,
                ),
              ),
            ],
          )
        ],
      ),
      ),
    );
  }

  static Widget sectionTitle(String title) {
    return Padding(
      padding:
          const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 11,
          fontWeight: FontWeight.bold,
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
        padding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 12,
        ),
        decoration: BoxDecoration(
          color: selected
              ? const Color(
                  0xffe7fbf8,
                )
              : Colors.transparent,
          borderRadius:
              BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: Colors.grey[700],
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(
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
            const Duration(milliseconds: 150),
        decoration: BoxDecoration(
          color: hover
              ? const Color(
                  0xfff2fdfb,
                )
              : Colors.transparent,
          borderRadius:
              BorderRadius.circular(8),
        ),
        child: widget.child,
      ),
    );
  }
}





