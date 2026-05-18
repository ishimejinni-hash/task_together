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
      home: ActivityLogsPage(),
    );
  }
}

class ActivityLogsPage extends StatefulWidget {
  const ActivityLogsPage({super.key});

  @override
  State<ActivityLogsPage> createState() =>
      _ActivityLogsPageState();
}

class _ActivityLogsPageState
    extends State<ActivityLogsPage> {
  List<String> archivedTasks = [
    "Data Flow Diagram (DFD)",
    "Scope and Limitations",
  ];

  void deleteTask(int index) {
    setState(() {
      archivedTasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8f8f8),
      body: Row(
        children: [
          const Sidebar(),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
                vertical: 25,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const Text( "Activity Logs",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    const SizedBox(
                        height: 30),

                    activityCard(
                      color:
                          const Color(
                              0xffdbeeff),
                      title:  "Project Context",
                      subtitle: "Tristan Liwanag Change the Status of Project Context to In Progress",
                      date:  "March 12, 10:30 PM",
                      status:  "IN PROGRESS",
                      statusColor:
                          const Color(
                              0xff6f8de9),
                    ),

                    const SizedBox(
                        height: 15),

                    activityCard(
                      color:
                          const Color(
                              0xfffff6d9),
                      title:  "Flowchart",
                      subtitle:  "Submitted by Bianca Mae Ramirez",
                      date:  "March 12, 8:43 PM",
                      status:  "COMPLETED",
                      statusColor:
                          const Color(
                              0xff8ed9b3),
                    ),

                    const SizedBox(
                        height: 15),

                    activityCard(
                      color:
                          const Color(
                              0xffffddd7),
                      title:  "Data Flow Diagram",
                      subtitle:  "Auto Assign by the System",
                      date: "March 11, 2:32 AM",
                      status:  "PENDING",
                      statusColor:
                          const Color(
                              0xffd8d8d8),
                    ),

                    const SizedBox(
                        height: 15),

                    activityCard(
                      color:
                          const Color(
                              0xffdff7f1),
                      title: "Introduction",
                      subtitle: "Michelle Gealon Change the Status of Introduction to Completed",
                      date: "March 10, 2:23 PM",
                      status: "COMPLETED",
                      statusColor:
                          const Color(
                              0xff8ed9b3),
                    ),

                    const SizedBox(
                        height: 45),

                    Text( "ARCHIVED TASKS (${archivedTasks.length})",
                      style:
                          const TextStyle(
                        fontSize: 20,
                        fontWeight:
                            FontWeight
                                .w600,
                      ),
                    ),

                    const SizedBox(
                        height: 25),

                    ListView.builder(
                      shrinkWrap: true,
                      physics:
                          const NeverScrollableScrollPhysics(),
                      itemCount:
                          archivedTasks
                              .length,
                      itemBuilder:
                          (context,
                              index) {
                        return Padding(
                          padding:
                              const EdgeInsets.only(
                            bottom: 20,
                          ),
                          child:
                              archivedTask(
                            archivedTasks[
                                index],
                            () {
                              deleteTask(
                                  index);
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget activityCard({
    required Color color,
    required String title,
    required String subtitle,
    required String date,
    required String status,
    required Color statusColor,
  }) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 18,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(14),
        border: Border.all(
          color:
              Colors.grey.shade300,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration:
                BoxDecoration(
              color: color,
              borderRadius:
                  BorderRadius
                      .circular(
                          8),
            ),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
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
                    fontSize: 17,
                  ),
                ),
                const SizedBox(
                    height: 5),
                Text(
                  subtitle,
                  style:
                      TextStyle(
                    color: Colors
                        .grey[600],
                    fontSize:
                        13,
                  ),
                ),
                const SizedBox(
                    height: 4),
                Text(
                  date,
                  style:
                      TextStyle(
                    color: Colors
                        .grey[500],
                    fontSize:
                        12,
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 7,
            ),
            decoration:
                BoxDecoration(
              color: statusColor
                  .withOpacity(
                      .25),
              borderRadius:
                  BorderRadius
                      .circular(
                          30),
            ),
            child: Text(
              status,
              style:
                  TextStyle(
                color:
                    statusColor,
                fontWeight:
                    FontWeight
                        .w600,
                fontSize:
                    11,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget archivedTask(
      String title,
      VoidCallback onDelete) {
    return Row(
      children: [
        Text(
          title,
          style:
              const TextStyle(
            fontSize: 15,
          ),
        ),
        const Spacer(),

        const Icon(
          Icons.restore,
          color: Colors.blue,
          size: 18,
        ),

        const SizedBox(width: 20),

        InkWell(
          onTap: onDelete,
          child: Icon(
            Icons.delete_outline,
            color:
                Colors.grey[500],
            size: 18,
          ),
        ),
      ],
    );
  }
}

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      color: Colors.white,
      padding:
          const EdgeInsets.only(
        left: 25,
        top: 30,
        right: 20,
      ),
      child:
          SingleChildScrollView(
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment
                  .start,
          children: [
            const Text(
              "TASK\nTogether",
              style: TextStyle(
                color: Color(
                    0xff00bfa5),
                fontSize: 28,
                fontWeight:
                    FontWeight
                        .bold,
              ),
            ),

            const SizedBox( height: 30),

            menuItem( Icons .dashboard_outlined,  "Dashboard", ),

            const SizedBox( height: 20),

            sectionTitle("PERSONAL"),
            menuItem( Icons.person_outline, "Profile",),

            const SizedBox( height: 20),

            sectionTitle( "TEAM MANAGEMENT"),
            menuItem( Icons .group_outlined, "Team Members", ),
            menuItem(Icons.check_circle_outline, "Tasks",  ),
            menuItem( Icons .layers_outlined, "My Teams",  ),
            menuItem( Icons .message_outlined, "Messages", ),
            menuItem( Icons .add_box_outlined, "Create Task", ),

            const SizedBox(  height: 20),

            sectionTitle("UPDATES"),
            menuItem( Icons.notifications_none, "Notification", ),

            const SizedBox(height: 20),
            sectionTitle("APPROVAL"),
            menuItem( Icons.more_horiz, "Pending Approval", ),

            const SizedBox( height: 20),

            sectionTitle( "MONITORING"),
            menuItem( Icons.bar_chart, "Report & Analytics",  ),
            menuItem( Icons .insert_chart_outlined, "Activity Logs", selected: true,  ),

            const SizedBox( height: 20),

            sectionTitle( "SYSTEM"),
            menuItem( Icons.settings,  "Settings", ),

            const Row(
              children: [
                Icon(
                  Icons.logout,
                  color:
                      Colors.red,
                  size: 18,
                ),
                SizedBox(
                    width: 10),
                Text(
                  "Logout",
                  style:
                      TextStyle(
                    color: Colors
                        .red,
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
        bottom: 8,
      ),
      child: Text(
        title,
        style:
            const TextStyle(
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
        decoration:
            BoxDecoration(
          color: selected
              ? const Color(
                  0xffe7fbf8)
              : Colors
                  .transparent,
          borderRadius:
              BorderRadius
                  .circular(
                      8),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: Colors
                  .grey[700],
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
  State<HoverTile>
      createState() =>
          _HoverTileState();
}

class _HoverTileState
    extends State<HoverTile> {
  bool hover = false;

  @override
  Widget build(
      BuildContext context) {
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
      child:
          AnimatedContainer(
        duration:
            const Duration(
          milliseconds: 150,
        ),
        decoration:
            BoxDecoration(
          color: hover
              ? const Color(
                  0xfff2fdfb)
              : Colors
                  .transparent,
          borderRadius:
              BorderRadius
                  .circular(
                      8),
        ),
        child:
            widget.child,
      ),
    );
  }
}
