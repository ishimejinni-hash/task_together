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
      home: PendingApprovalPage(),
    );
  }
}

class PendingApprovalPage extends StatefulWidget {
  const PendingApprovalPage({super.key});

  @override
  State<PendingApprovalPage> createState() => _PendingApprovalPageState();
}

class _PendingApprovalPageState extends State<PendingApprovalPage> {
  String selectedTab = 'All';

  final List<Map<String, String>> tasks = [
    {'title': 'System Flowchart', 'group': 'Capstone - Group 3', 'type': 'Self Assign'},
    {'title': 'Mobile UI Design', 'group': 'Capstone - Group 3', 'type': 'Swap Task'},
    {'title': 'MAD - Back End', 'group': 'MAD - Group 2', 'type': 'Completions'},
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = selectedTab == 'All'
        ? tasks
        : tasks.where((t) => t['type'] == selectedTab).toList();

    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),
      body: Row(
        children: [
          const Sidebar(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Pending Approval', style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 30),
                  Row(
                    children: ['All', 'Self Assign', 'Swap Task', 'Completions']
                        .map((e) => _tab(e))
                        .toList(),
                  ),
                  const SizedBox(height: 25),
                  Expanded(
                    child: ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (_, i) => _taskCard(filtered[i]),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _tab(String text) {
    final active = selectedTab == text;
    return GestureDetector(
      onTap: () => setState(() => selectedTab = text),
      child: Container(
        margin: const EdgeInsets.only(right: 40),
        child: Column(children: [
          Text(text, style: TextStyle(color: active ? const Color(0xff16c6b0) : Colors.black, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          if (active) Container(width: 50, height: 2, color: const Color(0xff16c6b0))
        ]),
      ),
    );
  }

  Widget _taskCard(Map<String, String> task) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade300)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(task['title']!, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(task['group']!, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 20),
        Row(children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () => _showResult(true),
              child: Text(task['type'] == 'Swap Task' ? 'Swap Task' : 'Approve'),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: ElevatedButton(
              onPressed: () => _showResult(false),
              child: Text(task['type'] == 'Completions' ? 'Approve' : 'Decline'),
            ),
          )
        ])
      ]),
    );
  }

  void _showResult(bool approved) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: SizedBox(
          width: 300,
          height: 250,
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(approved ? Icons.verified : Icons.close, size: 70, color: approved ? Colors.teal : Colors.red),
            const SizedBox(height: 20),
            Text(approved ? 'Approve Task' : 'Declined Task', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(approved ? 'Task approved successfully.' : 'Task Declined.'),
            const SizedBox(height: 25),
            SizedBox(
              width: 180,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Back to Dashboard'),
              ),
            )
          ]),
        ),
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

            menuItem( Icons.dashboard_outlined,    "Dashboard",),

            const SizedBox(height: 20),
            sectionTitle("PERSONAL"),
            menuItem( Icons.person_outline,"Profile",),

            const SizedBox(height: 20),
            sectionTitle( "TEAM MANAGEMENT"),
            menuItem(Icons.group_outlined, "Team Members",),
            menuItem( Icons.check_circle_outline, "Tasks", ),
            menuItem( Icons.layers_outlined, "My Teams",),
            menuItem(Icons.message_outlined, "Messages", ),
            menuItem(  Icons.add_box_outlined, "Create Task",),

            const SizedBox(height: 20),
            sectionTitle("UPDATES"),
          menuItem(  Icons.notifications_none, "Notification",),

             const SizedBox(height: 20),
            sectionTitle("APPROVAL"),
          menuItem(  Icons.more_horiz, "Pending Approval", selected: true,),

            const SizedBox(height: 20),
            sectionTitle("MONITORING"),
            menuItem( Icons.bar_chart, "Report & Analytics",),
            menuItem( Icons.insert_chart_outlined,"Activity Logs", ),

            const SizedBox(height: 20),
            sectionTitle("SYSTEM"),
            menuItem(Icons.settings, "Settings", ),
              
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








