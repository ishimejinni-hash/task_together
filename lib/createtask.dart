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
      home: const CreateTaskPage(),
    );
  }
}

class CreateTaskPage extends StatefulWidget {
  const CreateTaskPage({super.key});

  @override
  State<CreateTaskPage> createState() =>
      _CreateTaskPageState();
}

class _CreateTaskPageState
    extends State<CreateTaskPage> {
  final titleController =
      TextEditingController();

  final descController =
      TextEditingController();

  final dueDateController =
      TextEditingController();

  final categoryController =
      TextEditingController();

  String? selectedStatus;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xfff5f5f5),

      body: Row(
        children: [
          
          const Sidebar(),

          Expanded(
            child: Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 60,
                vertical: 35,
              ),

              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [
                   
                    Container(
                      height: 1,
                      color: Colors.grey
                          .withOpacity(.2),
                    ),

                    const SizedBox(
                        height: 25),

                    const Text(
                      "Task Details",

                      style: TextStyle(
                        fontSize: 32,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                        height: 5),

                    const Text(
                      "Add a new task for your team",

                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(
                        height: 40),
                   
                    label("TASK TITLE"),

                    SizedBox(
                      width: 350,
                      child: HoverTextField(
                        controller:
                            titleController,
                        hint:
                            "Input Here...",
                      ),
                    ),

                    const SizedBox(
                        height: 28),
                  
                    label(
                        "TASK DESCRIPTION"),

                    SizedBox(
                      width: double.infinity,
                      child: HoverTextField(
                        controller:
                            descController,
                        hint:
                            "Add description or instructions",
                        lines: 4,
                      ),
                    ),

                    const SizedBox(
                        height: 28),

                    label("DUE DATE"),

                    SizedBox(
                      width: 280,
                      child: HoverTextField(
                        controller:
                            dueDateController,
                        hint:
                            "mm/dd/yyyy",
                      ),
                    ),

                    const SizedBox(
                        height: 28),

                    label("STATUS"),

                    SizedBox(
                      width: 180,

                      child:
                          DropdownButtonFormField<
                              String>(
                        value:
                            selectedStatus,

                        hint: const Text(
                          "Status",
                        ),

                        items: const [
                          DropdownMenuItem(
                            value: "High",
                            child:
                                Text("High"),
                          ),

                          DropdownMenuItem(
                            value:
                                "Medium",
                            child: Text(
                                "Medium"),
                          ),

                          DropdownMenuItem(
                            value: "Low",
                            child:
                                Text("Low"),
                          ),
                        ],

                        onChanged: (value) {
                          setState(() {
                            selectedStatus =
                                value;
                          });
                        },

                        decoration:
                            InputDecoration(
                          filled: true,
                          fillColor:
                              Colors.white,

                          contentPadding:
                              const EdgeInsets
                                  .symmetric(
                            horizontal: 14,
                            vertical: 15,
                          ),

                          border:
                              OutlineInputBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(
                                        5),
                            borderSide:
                                BorderSide.none,
                          ),

                          enabledBorder:
                              OutlineInputBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(
                                        5),

                            borderSide:
                                BorderSide(
                              color: Colors
                                  .grey
                                  .withOpacity(
                                      .2),
                            ),
                          ),

                          focusedBorder:
                              OutlineInputBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(
                                        5),

                            borderSide:
                                const BorderSide(
                              color:
                                  Colors.blue,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 28),

                    label("CATEGORY"),

                    SizedBox(
                      width: 350,
                      child: HoverTextField(
                        controller:
                            categoryController,
                        hint:
                            "Input Here...",
                      ),
                    ),

                    const SizedBox(
                        height: 55),

                    Center(
  child: SizedBox(
    width: 420,
    height: 52,

    child: ElevatedButton(
      style:
          ElevatedButton.styleFrom(
        elevation: 0,

        backgroundColor:
            Colors.grey.shade400,

        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(
                  6),
        ),
      ),

      onPressed: () {

        Navigator.push(
          context,

          MaterialPageRoute(
            builder: (context) =>
                const TaskPartsPage(),
          ),
        );
      },

      child: const Text(
        "Add Task Parts",

        style: TextStyle(
          color: Colors.white,
          fontSize: 15,
          fontWeight:
              FontWeight.w600,
        ),
      ),
    ),
  ),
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

  Widget label(String text) {
    return Padding(
      padding:
          const EdgeInsets.only(
        bottom: 10,
      ),

      child: Text(
        text,

        style: const TextStyle(
          fontWeight:
              FontWeight.bold,

          fontSize: 12,

          letterSpacing: 1,

          color: Colors.black54,
        ),
      ),
    );
  }
}

class HoverTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final int lines;

  const HoverTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.lines = 1,
  });

  @override
  State<HoverTextField> createState() =>
      _HoverTextFieldState();
}

class _HoverTextFieldState
    extends State<HoverTextField> {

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

      child: TextField(
        controller: widget.controller,
        maxLines: widget.lines,

        decoration: InputDecoration(
          hintText:
              hover ? '' : widget.hint,

          filled: true,
          fillColor: Colors.white,

          contentPadding:
              const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 14,
          ),

          border: OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(8),

            borderSide: BorderSide(
              color:
                  Colors.grey.shade300,
            ),
          ),

          enabledBorder:
              OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(8),

            borderSide: BorderSide(
              color:
                  Colors.grey.shade300,
            ),
          ),

          focusedBorder:
              OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(8),

            borderSide:
                const BorderSide(
              color: Colors.blue,
            ),
          ),
        ),
      ),
    );
  }
}

class TaskPartsPage extends StatefulWidget {
  const TaskPartsPage({super.key});

  @override
  State<TaskPartsPage> createState() => _TaskPartsPageState();
}

class _TaskPartsPageState extends State<TaskPartsPage> {
  String? selectedTeam;
  String? selectedStatus;

  final List<String> members = [
    "Bianca Ramirez",
    "Tristan Liwanag",
  ];

  void showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Container(
            width: 320,
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 28,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 85,
                  height: 85,
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.check_circle_outline,
                      color: Colors.green,
                      size: 50,
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                const Text(
                  "Create Task Successful!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  "Task created successfully. The task has been added to the system.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade400,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Back to My task",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f6f6),

      body: Row(
        children: [
          const Sidebar(),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Task Parts',
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 4),

                            Text(
                              'Add a new parts for your team',
                              style: TextStyle(
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Container(
                        width: 52,
                        height: 52,
                        decoration: const BoxDecoration(
                          color: Color(0xff11c5a3),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 1.5,
                              ),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.add,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                   const Text( 'TEAM', style: TextStyle( fontSize: 12,
                          fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 8),

                  SizedBox(
                    width: 240,
                    child: DropdownButtonFormField(
                      value: selectedTeam,
                      decoration: _decoration(),
                      hint: const Text('Select Team'),
                      items: [
                        'Capstone 1',
                        'Game Development',
                        'MAD 1'
                      ]
                          .map(
                            (e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        setState(() {
                          selectedTeam = v;
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 14),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    color: const Color(0xfff4f6ff),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.expand_more,
                          size: 18,
                          color: Colors.blue,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Task 1',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacer(),
                        Icon(
                          Icons.delete_outline,
                          color: Colors.grey,
                        )
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  _field('TASK TITLE', 'Input Here...'),
                  _field('CATEGORY', 'Input Here...'),

                  const Text(
                    'PRIORITY',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 8),

                  SizedBox(
                    width: 140,
                    child: DropdownButtonFormField(
                      value: selectedStatus,
                      decoration: _decoration(),
                      hint: const Text('Status'),
                      items: ['High', 'Medium', 'Low']
                          .map(
                            (e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        setState(() {
                          selectedStatus = v;
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  _field('DUE DATE', 'mm/dd   /yyyy'),

                  _field(
                    'ADDITIONAL DETAILS',
                    'Add description or instructions',
                    maxLines: 4,
                  ),

                  const Text(
                    'ATTACHMENTS',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Container(
                    height: 50,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                      borderRadius:
                          BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Text(
                        '📎      Attach File or Upload Documents',
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    'ASSIGN TO',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: _assignCard(
                          'Officers',
                          'Open slots for team',
                        ),
                      ),

                      const SizedBox(width: 8),

                      Expanded(
                        child: _assignCard(
                          'Team',
                          'Pick specific people',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                      borderRadius:
                          BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [

                              Row(
                                children: [
                                  const Text(
                                    'Auto-Assign Task',
                                    style: TextStyle(
                                      fontWeight:
                                          FontWeight.w600,
                                    ),
                                  ),

                                  const Spacer(),

                                  Container(
                                    padding:
                                        const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration:
                                        BoxDecoration(
                                      color: const Color(
                                          0xffd8fff4),
                                      borderRadius:
                                          BorderRadius
                                              .circular(
                                                  20),
                                    ),
                                    child: const Text(
                                      'RECOMMENDED',
                                      style: TextStyle(
                                        color: Color(
                                            0xff11c5a3),
                                        fontSize: 10,
                                        fontWeight:
                                            FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 4),

                              const Text(
                                'Assign task automatically',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 14),

                        const Icon(
                          Icons.radio_button_unchecked,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xfff7f7fb),
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        const Text(
                          'ASSIGN TO',
                          style: TextStyle(
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        TextField(
                          decoration: InputDecoration(
                            border:
                                OutlineInputBorder(
                              borderRadius:
                                  BorderRadius
                                      .circular(8),
                            ),
                            hintText:
                                'Search team members...',
                            prefixIcon:
                                const Icon(Icons.search),
                          ),
                        ),

                        const SizedBox(height: 12),

                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [

                            ...members.map(
                              (member) => Chip(
                                backgroundColor:
                                    Colors.white,
                                shape: StadiumBorder(
                                  side: BorderSide(
                                    color: Colors
                                        .grey.shade300,
                                  ),
                                ),
                                avatar: CircleAvatar(
                                  backgroundColor:
                                      Colors.purple
                                          .withOpacity(
                                              .15),
                                  child: Text(
                                    member[0],
                                    style:
                                        const TextStyle(
                                      color:
                                          Colors.purple,
                                    ),
                                  ),
                                ),
                                label: Text(member),
                              ),
                            ),

                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.grey,
                                  width: 1.2,
                                ),
                              ),
                              child: const Icon(
                                Icons.add,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  Center(
                    child: SizedBox(
                      width: 340,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Proceeding to Task Distribution...",
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Colors.grey.shade400,
                          elevation: 0,
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                                    10),
                          ),
                        ),
                        child: const Text(
                          'Proceed to Task Distribution',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Center(
                    child: SizedBox(
                      width: 340,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: showSuccessDialog,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Colors.grey.shade400,
                          elevation: 0,
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                                    10),
                          ),
                        ),
                        child: const Text(
                          'Create Tasks',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _field(
    String label,
    String hint, {
    int maxLines = 1,
  }) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              maxLines: maxLines,
              decoration: _decoration(
                hint: hint,
              ),
            ),
          ],
        ),
      );

  Widget _assignCard(
    String title,
    String subtitle,
  ) =>
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: Colors.grey.shade300,
          ),
          borderRadius:
              BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight:
                          FontWeight.w600,
                    ),
                  ),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.radio_button_unchecked,
              color: Colors.grey,
            ),
          ],
        ),
      );

  InputDecoration _decoration({
    String? hint,
  }) =>
      InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(8),
          borderSide: BorderSide(
            color: Colors.grey.shade300,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(8),
          borderSide: BorderSide(
            color: Colors.grey.shade300,
          ),
        ),
      );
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
            menuItem(  Icons.add_box_outlined, "Create Task", selected: true, ),
           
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