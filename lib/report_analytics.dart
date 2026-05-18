import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

void main() {
  runApp(const TaskTogetherApp());
}

class TaskTogetherApp extends StatelessWidget {
  const TaskTogetherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ReportAnalyticsPage(),
    ); } }

class ReportAnalyticsPage extends StatefulWidget {
  const ReportAnalyticsPage({super.key});

  @override
  State<ReportAnalyticsPage> createState() =>
      _ReportAnalyticsPageState();
}

class _ReportAnalyticsPageState
    extends State<ReportAnalyticsPage> {
  String? selectedTeam;
  String? selectedChapter;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffafafa),
      body: Row(
        children: [
          const Sidebar(),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Report and Analytics",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff101828),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // TEAM SELECT
 SizedBox(
  width: 170,
  height: 38,
  child: DropdownButtonFormField<String>(
    value: selectedTeam,
     hint: const Text(" Select Team"),
    decoration: InputDecoration(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      filled: true,
      fillColor: Colors.white,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(
          color: Color(0xff16c6b0),
        ),
      ),
    ),
    icon: const Icon(Icons.keyboard_arrow_down),
    style: const TextStyle(
      color: Color(0xff16c6b0),
      fontSize: 12,
      fontWeight: FontWeight.w600,
    ),
    items: const [
      DropdownMenuItem(
        value: "Capstone - Group 2",
        child: Text("Capstone - Group 2"),
      ),
      DropdownMenuItem(
        value: "IAS - Group 1",
        child: Text("IAS - Group 1"),
      ),
      DropdownMenuItem(
        value: "USB Organization",
        child: Text("USB Organization"),
      ),
    ],
    onChanged: (value) {
      setState(() {
        selectedTeam = value!;
      });
    },
  ),
),
                  const SizedBox(height: 20),

                  // PROJECT PROGRESS
                  Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xffe6e6e6),
                      ),
                    ),
                    child: Column(
                      children: [
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "PROJECT PROGRESS",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        // Pie Chart
Center(
  child: SizedBox(
    width: 320,
    height: 320,
    child: PieChart(
      PieChartData(
        sectionsSpace: 0,
        centerSpaceRadius: 0,

        //  alignment ng chart
        startDegreeOffset: 180,

        borderData: FlBorderData(show: false),

        sections: [
          PieChartSectionData(
            value: 25,
            color: const Color(0xff9334E6),
            radius: 160,
            title: "Bianca - 25 %",
            titlePositionPercentageOffset: 0.48,
            titleStyle: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),

          PieChartSectionData(
            value: 25,
            color: const Color(0xffE31C79),
            radius: 160,
            title: "Trisha - 25 %",
            titlePositionPercentageOffset: 0.48,
            titleStyle: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),

          PieChartSectionData(
            value: 19,
            color: const Color(0xff2962FF),
            radius: 160,
            title: "Michelle - 19 %",
            titlePositionPercentageOffset: 0.50,
            titleStyle: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),

          PieChartSectionData(
            value: 19,
            color: const Color(0xffF25C05),
            radius: 160,
            title: "Jennilyn - 19 %",
            titlePositionPercentageOffset: 0.50,
            titleStyle: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),

          PieChartSectionData(
            value: 22,
            color: const Color(0xff39C9A6),
            radius: 160,
            title: "Tristan - 22 %",
            titlePositionPercentageOffset: 0.50,
            titleStyle: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    ),
  ),
),
                        const SizedBox(height: 30),


                        const Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceEvenly,
                          children: [
                            Column(
                              children: [
                                Text(
                                  "128",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 28,
                                  ),
                                ),
                                Text(
                                  "Total Tasks",
                                  style: TextStyle(
                                      color: Colors.grey),
                                )
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  "92",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 28,
                                  ),
                                ),
                                Text(
                                  "Done",
                                  style: TextStyle(
                                      color: Colors.grey),
                                )
                              ],
                            ),
                          ],
                        )
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  Row(
                    children: [
                      statCard(
                        "34",
                        "Total Task",
                        Icons.description_outlined,
                        const Color(0xfff0efff),
                      ),
                      const SizedBox(width: 20),
                      statCard(
                        "19",
                        "Completed",
                        Icons.check_circle_outline,
                        const Color(0xffeefaf2),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [
                      statCard(
                        "11",
                        "Pending",
                        Icons.access_time,
                        const Color(0xfffff7e8),
                      ),
                      const SizedBox(width: 20),
                      statCard(
                        "4",
                        "Overdue",
                        Icons.warning_amber_outlined,
                        const Color(0xfffff1f1),
                      ),
                    ],
                  ),
//Team contributors
                  const SizedBox(height: 35),

const Text(
  "TEAM CONTRIBUTIONS",
  style: TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
  ),
),

const SizedBox(height: 20),

SizedBox(
  width: 150,
  height: 38,
  child: DropdownButtonFormField<String>(
    value: selectedChapter,
    hint: const Text("Select Chapter"),
    decoration: InputDecoration(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      filled: true,
      fillColor: Colors.white,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(
          color: Color(0xff16c6b0),
        ),
      ),
    ),
    icon: const Icon(Icons.keyboard_arrow_down),
    style: const TextStyle(
      color: Color(0xff16c6b0),
      fontSize: 12,
      fontWeight: FontWeight.w600,
    ),
    items: const [
      DropdownMenuItem(
        value: "Chapter 1",
        child: Text("Chapter 1"),
      ),
      DropdownMenuItem(
        value: "Chapter 2",
        child: Text("Chapter 2"),
      ),
      DropdownMenuItem(
        value: "Chapter 3",
        child: Text("Chapter 3"),
      ),
    ],
    onChanged: (value) {
      setState(() {
        selectedChapter = value!;
      });
    },
  ),
),
                  const SizedBox(height: 20),


                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xffe6e6e6),
                      ),
                    ),
                    child: const Column(
                      children: [
                        ContributionTile(
                          name: "Trisha Mae Mabini",
                          task: "Project Context",
                        ),
                        ContributionTile(
                          name: "Bianca Ramirez",
                          task: "Purpose and Description",
                        ),
                        ContributionTile(
                          name: "Jennilyn Santiago",
                          task: "Scope and Limitations",
                        ),
                        ContributionTile(
                          name: "Mich",
                          task: "Introduction",
                        ),
                        ContributionTile(
                          name: "Tristan Liwanag",
                          task: "General Objectives",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  Center(
                    child: SizedBox(
                      width: 450,
                      height: 52,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey,
                        ),
                        onPressed: () {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        child: Container(
          width: 320,
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor:
                    const Color(0xffdff6e8),
                child: const Icon(
                  Icons.check,
                  color: Colors.green,
                  size: 34,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Download Complete",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Your report is ready.",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 20),

              Container(
                padding:
                    const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(
                      0xffeefaf2),
                  borderRadius:
                      BorderRadius.circular(
                          8),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.picture_as_pdf,
                      color: Colors.red,
                    ),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                      children: [
                        Text(
                          "Chapter 1_Report.pdf",
                        ),
                        Text(
                          "Open File",
                          style: TextStyle(
                            color:
                                Colors.grey,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.white,
                    side: const BorderSide(
                      color:
                          Color(0xffd9d9d9),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(
                        context);
                  },
                  child: const Text(
                    "DONE",
                    style: TextStyle(
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
},
                        icon: const Icon(
                          Icons.download_outlined,
                          color: Colors.white,
                        ),
                        label: const Text(
                          "Export Report",
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget statCard(
      String num,
      String label,
      IconData icon,
      Color color,
      ) {
    return Expanded(
      child: Container(
        height: 110,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28),
            const SizedBox(height: 8),
            Text(
              num,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 28,
              ),
            ),
            Text(
              label,
              style:
              const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

class ContributionTile extends StatelessWidget {
  final String name;
  final String task;

  const ContributionTile({
    super.key,
    required this.name,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
      const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xfffafafa),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor:
            Color(0xffe7fbf8),
            child: Text("T"),

          ),
          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
                Text(
                  task,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),


          Container(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: const Color(
                  0xffdbe7ff),
              borderRadius:
              BorderRadius.circular(20),
            ),
            child: const Text(
              "IN PROGRESS",
              style: TextStyle(
                color: Colors.blue,
                fontSize: 11,
                fontWeight:
                FontWeight.bold,
              ),
            ),
          )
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
                fontWeight:
                FontWeight.bold,
                fontSize: 28,
              ),
            ),

            const SizedBox(height: 30),

            menuItem( Icons.dashboard_outlined, "Dashboard",),

            const SizedBox(height: 20),
           
            sectionTitle("PERSONAL"),
               
            menuItem( Icons.person_outline,"Profile", ),

            const SizedBox(height: 20),
            
             sectionTitle("TEAM MANAGEMENT"),
            
            menuItem( Icons.group_outlined, "Team Members", ),
            menuItem( Icons.check_circle_outline, "Tasks" ),
            menuItem( Icons.layers_outlined, "My Teams", ),
            menuItem( Icons.message_outlined,  "Messages", ),
            menuItem( Icons.add_box_outlined, "Create Task", ),

            const SizedBox(height: 20),
            
             sectionTitle("UPDATES"),
         
            menuItem( Icons.notifications_none,"Notification",  ),

            const SizedBox(height: 20),
            sectionTitle("APPROVAL"),
            menuItem( Icons.more_horiz, "Pending Approval", ),


            const SizedBox(height: 20),
           
            sectionTitle("MONITORING"),
            menuItem( Icons.bar_chart, "Report & Analytics",  selected: true, ),
            menuItem( Icons.insert_chart_outlined, "Activity Logs",  ),

            const SizedBox(height: 20),
            
            sectionTitle("SYSTEM"),
            
            menuItem( Icons.settings, "Settings",  ),
            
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
