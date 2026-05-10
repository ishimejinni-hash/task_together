import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dashboard_controller.dart';

// ── Dashboard Screen ──────────────────────────────────────────────────────────

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DashboardController());
    final isWide = MediaQuery.of(context).size.width > 700;

    if (isWide) {
      return Scaffold(
        backgroundColor: const Color(0xFFF3F4F6),
        body: Row(
          children: [
            _Sidebar(controller: controller),
            Expanded(
              child: GetBuilder<DashboardController>(
                builder: (c) => _buildPage(c),
              ),
            ),
          ],
        ),
      );
    }

    // Mobile: hamburger + drawer
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Icons.menu_rounded, color: Color(0xFF374151)),
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        ),
        title: const _TTLogo(),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined,
                color: Color(0xFF374151)),
            onPressed: () {},
          ),
        ],
      ),
      drawer: Drawer(
        child: _Sidebar(controller: controller, isDrawer: true),
      ),
      body: GetBuilder<DashboardController>(
        builder: (c) => _buildPage(c),
      ),
    );
  }

  Widget _buildPage(DashboardController controller) {
    final index = controller.selectedIndex;
    if (index == 0) return _DashboardContent(controller: controller);
    return _StubPage(label: controller.navItems[index].label);
  }
}

// ── Sidebar ───────────────────────────────────────────────────────────────────

class _Sidebar extends StatelessWidget {
  const _Sidebar({required this.controller, this.isDrawer = false});

  final DashboardController controller;
  final bool isDrawer;

  static const _teal = Color(0xFF2DC9A0);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
            child: const Align(
              alignment: Alignment.centerLeft,
              child: _TTLogo(),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: GetBuilder<DashboardController>(
              builder: (c) {
                return ListView.builder(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  itemCount: c.navItems.length,
                  itemBuilder: (context, i) {
                    final item = c.navItems[i];
                    final isSelected = c.selectedIndex == i;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (item.section != null) ...[
                          const SizedBox(height: 16),
                          Padding(
                            padding: const EdgeInsets.only(left: 8, bottom: 4),
                            child: Text(
                              item.section!,
                              style: const TextStyle(
                                color: Color(0xFF9CA3AF),
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),
                        ],
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(8),
                            onTap: () {
                              c.selectNav(i);
                              if (isDrawer) Navigator.pop(context);
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? _teal.withOpacity(0.1)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    item.icon,
                                    size: 18,
                                    color: isSelected
                                        ? _teal
                                        : const Color(0xFF6B7280),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      item.label,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: isSelected
                                            ? FontWeight.w600
                                            : FontWeight.w400,
                                        color: isSelected
                                            ? _teal
                                            : const Color(0xFF374151),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),

          // Logout button
          Padding(
            padding: const EdgeInsets.all(10),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: controller.logout,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 10),
                  child: const Row(
                    children: [
                      Icon(Icons.logout_rounded,
                          size: 18, color: Color(0xFFEF4444)),
                      SizedBox(width: 10),
                      Text(
                        'Logout',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFFEF4444),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Dashboard content ─────────────────────────────────────────────────────────

class _DashboardContent extends StatelessWidget {
  const _DashboardContent({required this.controller});
  final DashboardController controller;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              const Text(
                'Dashboard',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111827),
                ),
              ),
              const Spacer(),
              Container(
                width: 200,
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
                child: const Row(
                  children: [
                    SizedBox(width: 10),
                    Icon(Icons.search, size: 16, color: Color(0xFF9CA3AF)),
                    SizedBox(width: 6),
                    Text('Search Here...',
                        style: TextStyle(
                            color: Color(0xFF9CA3AF), fontSize: 13)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Welcome banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF2DC9A0),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome Back, Trisha!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Here's what happening to your teams today!",
                  style: TextStyle(color: Color(0xCCFFFFFF), fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),

          // Kanban Board
          const Text(
            'Kaban Board',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 14),
          LayoutBuilder(builder: (context, constraints) {
            final colWidth = (constraints.maxWidth - 32) / 3;
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _KanbanColumn(
                  title: 'Pending',
                  cards: controller.pendingCards,
                  width: colWidth,
                  color: const Color(0xFF6B7280),
                ),
                const SizedBox(width: 16),
                _KanbanColumn(
                  title: 'In Progress',
                  cards: controller.inProgressCards,
                  width: colWidth,
                  color: const Color(0xFFF59E0B),
                ),
                const SizedBox(width: 16),
                _KanbanColumn(
                  title: 'Completed',
                  cards: controller.completedCards,
                  width: colWidth,
                  color: const Color(0xFF2DC9A0),
                ),
              ],
            );
          }),
          const SizedBox(height: 28),

          // Pie chart section
          Row(
            children: [
              const Text(
                'CAPSTONE - GROUP 3',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF374151),
                  letterSpacing: 0.5,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF2DC9A0),
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text('View', style: TextStyle(fontSize: 13)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _PieChartWidget(slices: controller.pieSlices),
          const SizedBox(height: 28),

          // Team Contributions
          const Text(
            'Team Contributions',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 12),

          // Filter dropdown — wrapped in its own Obx
          Obx(() => Container(
                height: 32,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: controller.selectedMemberFilter.value,
                    style: const TextStyle(
                        color: Color(0xFF374151), fontSize: 12),
                    icon: const Icon(Icons.keyboard_arrow_down_rounded,
                        size: 16, color: Color(0xFF6B7280)),
                    items: controller.memberFilterOptions
                        .map((s) => DropdownMenuItem(
                              value: s,
                              child: Text(s),
                            ))
                        .toList(),
                    onChanged: (v) =>
                        controller.setMemberFilter(v ?? 'SELECT'),
                  ),
                ),
              )),
          const SizedBox(height: 12),

          // Members list — wrapped in its own Obx
          Obx(() => Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
                child: Column(
                  children: controller.filteredMembers
                      .map((m) => _TeamMemberRow(member: m))
                      .toList(),
                ),
              )),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

// ── Kanban column ─────────────────────────────────────────────────────────────

class _KanbanColumn extends StatelessWidget {
  const _KanbanColumn({
    required this.title,
    required this.cards,
    required this.width,
    required this.color,
  });

  final String title;
  final List<KanbanCard> cards;
  final double width;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                  width: 8,
                  height: 8,
                  decoration:
                      BoxDecoration(color: color, shape: BoxShape.circle)),
              const SizedBox(width: 6),
              Text(title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF374151),
                  )),
            ],
          ),
          const SizedBox(height: 10),
          ...cards.map((c) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _KanbanCardWidget(card: c),
              )),
        ],
      ),
    );
  }
}

class _KanbanCardWidget extends StatelessWidget {
  const _KanbanCardWidget({required this.card});
  final KanbanCard card;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: card.priorityColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              card.priority,
              style: TextStyle(
                color: card.priorityColor,
                fontSize: 9,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(card.title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF111827),
              )),
          const SizedBox(height: 4),
          Text(card.assignee,
              style:
                  const TextStyle(fontSize: 10, color: Color(0xFF6B7280))),
          const SizedBox(height: 2),
          Text(card.date,
              style:
                  const TextStyle(fontSize: 10, color: Color(0xFF9CA3AF))),
        ],
      ),
    );
  }
}

// ── Pie chart ─────────────────────────────────────────────────────────────────

class _PieChartWidget extends StatelessWidget {
  const _PieChartWidget({required this.slices});
  final List<PieSlice> slices;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 160,
          height: 160,
          child: CustomPaint(painter: _PiePainter(slices: slices)),
        ),
        const SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: slices
              .map((s) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                              color: s.color, shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 6),
                        Text(s.label,
                            style: const TextStyle(
                                fontSize: 12, color: Color(0xFF374151))),
                        const SizedBox(width: 4),
                        Text('${s.value.toInt()}%',
                            style: const TextStyle(
                                fontSize: 11, color: Color(0xFF9CA3AF))),
                      ],
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }
}

class _PiePainter extends CustomPainter {
  const _PiePainter({required this.slices});
  final List<PieSlice> slices;

  @override
  void paint(Canvas canvas, Size size) {
    final total = slices.fold<double>(0, (s, e) => s + e.value);
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 8;
    double startAngle = -3.14159 / 2;

    for (final slice in slices) {
      final sweepAngle = (slice.value / total) * 3.14159 * 2;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        true,
        Paint()
          ..color = slice.color
          ..style = PaintingStyle.fill,
      );
      startAngle += sweepAngle + 0.02;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ── Team member row ───────────────────────────────────────────────────────────

class _TeamMemberRow extends StatelessWidget {
  const _TeamMemberRow({required this.member});
  final TeamMember member;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF3F4F6))),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: member.avatarColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                member.name[0],
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(member.name,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111827),
                    )),
                Text(member.role,
                    style: const TextStyle(
                        fontSize: 11, color: Color(0xFF9CA3AF))),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF2DC9A0).withOpacity(0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              member.status,
              style: const TextStyle(
                color: Color(0xFF2DC9A0),
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Stub page ─────────────────────────────────────────────────────────────────

class _StubPage extends StatelessWidget {
  const _StubPage({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.construction_outlined,
              size: 48, color: Color(0xFF9CA3AF)),
          const SizedBox(height: 12),
          Text(label,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF374151),
              )),
          const SizedBox(height: 6),
          const Text('Coming soon',
              style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 13)),
        ],
      ),
    );
  }
}

// ── Logo ──────────────────────────────────────────────────────────────────────

class _TTLogo extends StatelessWidget {
  const _TTLogo();

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Task Together',
      style: TextStyle(
        fontFamily: 'serif',
        fontSize: 16,
        fontWeight: FontWeight.w900,
        color: Color(0xFF2DC9A0),
      ),
    );
  }
}