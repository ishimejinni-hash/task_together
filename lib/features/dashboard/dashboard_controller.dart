import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ── Models ────────────────────────────────────────────────────────────────────

class NavItem {
  const NavItem({
    required this.icon,
    required this.label,
    this.section,
  });
  final IconData icon;
  final String label;
  final String? section;
}

class KanbanCard {
  const KanbanCard({
    required this.title,
    required this.priority,
    required this.assignee,
    required this.date,
    required this.priorityColor,
  });
  final String title;
  final String priority;
  final String assignee;
  final String date;
  final Color priorityColor;
}

class PieSlice {
  const PieSlice({required this.value, required this.color, required this.label});
  final double value;
  final Color color;
  final String label;
}

class TeamMember {
  const TeamMember({
    required this.name,
    required this.role,
    required this.status,
    required this.avatarColor,
  });
  final String name;
  final String role;
  final String status;
  final Color avatarColor;
}

// ── Controller ────────────────────────────────────────────────────────────────

class DashboardController extends GetxController {
  // ── Navigation ──────────────────────────────────────────────────────────────
  // Plain int, updated via update() for GetBuilder compatibility
  int selectedIndex = 0;

  void selectNav(int index) {
    selectedIndex = index;
    update(); // triggers GetBuilder rebuilds
  }

  // ── Nav items ───────────────────────────────────────────────────────────────
  final List<NavItem> navItems = const [
    // OVERVIEW
    NavItem(icon: Icons.dashboard_outlined,     label: 'Dashboard'),
    NavItem(icon: Icons.check_circle_outline,   label: 'Approval'),
    NavItem(icon: Icons.person_outline,         label: 'Profile'),
    // TEAM MANAGEMENT
    NavItem(icon: Icons.groups_outlined,        label: 'Team Members',      section: 'TEAM MANAGEMENT'),
    NavItem(icon: Icons.task_outlined,          label: 'Tasks'),
    NavItem(icon: Icons.people_outline,         label: 'My Teams'),
    NavItem(icon: Icons.message_outlined,       label: 'Messages'),
    NavItem(icon: Icons.add_circle_outline,     label: 'Create Task'),
    NavItem(icon: Icons.notifications_outlined, label: 'Notification'),
    NavItem(icon: Icons.pending_outlined,       label: 'Pending Approval'),
    // REPORTS
    NavItem(icon: Icons.bar_chart_outlined,     label: 'Report & Analytics', section: 'REPORTS'),
    NavItem(icon: Icons.history_outlined,       label: 'Activity Logs'),
    // SYSTEM
    NavItem(icon: Icons.settings_outlined,      label: 'Settings',           section: 'SYSTEM'),
  ];

  // ── Kanban data ─────────────────────────────────────────────────────────────
  final List<KanbanCard> pendingCards = const [
    KanbanCard(
      title: 'Photography',
      priority: 'High Priority',
      assignee: 'Trisha Mae Malinis',
      date: 'Aug 20, 2024',
      priorityColor: Color(0xFFEF4444),
    ),
    KanbanCard(
      title: 'Backend MAD',
      priority: 'High Priority',
      assignee: 'Blanca Ramirez',
      date: 'Sep 10, 2024',
      priorityColor: Color(0xFFEF4444),
    ),
  ];

  final List<KanbanCard> inProgressCards = const [
    KanbanCard(
      title: 'Mobile UI Design',
      priority: 'High Priority',
      assignee: 'Trisha Mae Malinis',
      date: 'Sep 5, 2024',
      priorityColor: Color(0xFFEF4444),
    ),
    KanbanCard(
      title: 'Activity 1 MAD',
      priority: 'High Priority',
      assignee: 'Jennilyn Santiago',
      date: 'Sep 8, 2024',
      priorityColor: Color(0xFFEF4444),
    ),
  ];

  final List<KanbanCard> completedCards = const [
    KanbanCard(
      title: 'Data Flow Diagrams',
      priority: 'Activity',
      assignee: 'Blanca Ramirez',
      date: 'Aug 28, 2024',
      priorityColor: Color(0xFF2DC9A0),
    ),
    KanbanCard(
      title: 'Introduction Chapter 1',
      priority: 'Activity',
      assignee: 'Mich',
      date: 'Sep 1, 2024',
      priorityColor: Color(0xFF2DC9A0),
    ),
  ];

  // ── Pie chart data ──────────────────────────────────────────────────────────
  final List<PieSlice> pieSlices = const [
    PieSlice(value: 30, color: Color(0xFF2DC9A0), label: 'Trisha'),
    PieSlice(value: 20, color: Color(0xFF3B82F6), label: 'Blanca'),
    PieSlice(value: 20, color: Color(0xFFF59E0B), label: 'Jennilyn'),
    PieSlice(value: 15, color: Color(0xFFEF4444), label: 'Mich'),
    PieSlice(value: 15, color: Color(0xFF8B5CF6), label: 'Tristan'),
  ];

  // ── Team members ────────────────────────────────────────────────────────────
  final List<TeamMember> teamMembers = const [
    TeamMember(name: 'Trisha Mae Mabini', role: 'Chapter 3, UI Design',    status: 'IN PROGRESS', avatarColor: Color(0xFF2DC9A0)),
    TeamMember(name: 'Bianca Ramirez',     role: 'Chapter 3 Documentation', status: 'IN PROGRESS', avatarColor: Color(0xFF3B82F6)),
    TeamMember(name: 'Jennilyn Santiago',  role: 'Draw and Limitations',    status: 'IN PROGRESS', avatarColor: Color(0xFFF59E0B)),
    TeamMember(name: 'Mich',               role: 'Introduction',            status: 'IN PROGRESS', avatarColor: Color(0xFF8B5CF6)),
    TeamMember(name: 'Tristan Liwanag',     role: 'General Objectives',      status: 'IN PROGRESS', avatarColor: Color(0xFF2DC9A0)),
  ];

  // ── Filter / dropdown ───────────────────────────────────────────────────────
  // Keep as .obs so the Obx in the dropdown still works fine
  final selectedMemberFilter = 'SELECT'.obs;

  void setMemberFilter(String value) => selectedMemberFilter.value = value;

  List<TeamMember> get filteredMembers {
    if (selectedMemberFilter.value == 'SELECT') return teamMembers;
    return teamMembers
        .where((m) => m.name == selectedMemberFilter.value)
        .toList();
  }

  List<String> get memberFilterOptions =>
      ['SELECT', ...teamMembers.map((m) => m.name)];

  // ── Logout ──────────────────────────────────────────────────────────────────
  void logout() {
    Get.offAllNamed('/login');
  }
}