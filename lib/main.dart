import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'delivery_model.dart';
import 'delivery_detail_screen.dart';

void main() {
  runApp(const DeliveryCompanionApp());
}

class DeliveryCompanionApp extends StatelessWidget {
  const DeliveryCompanionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SwiftRoute Driver',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
        scaffoldBackgroundColor: const Color(0xFFF1F5F9),
        useMaterial3: true,
      ),
      home: const MobileFrame(child: DriverDashboardScreen()),
    );
  }
}

class MobileFrame extends StatelessWidget {
  final Widget child;
  const MobileFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 600) {
          return Container(
            color: const Color(0xFFCBD5E1),
            alignment: Alignment.center,
            child: Container(
              width: 420,
              height: 820,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(32),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 25)],
                border: Border.all(color: Colors.grey.shade800, width: 6),
              ),
              clipBehavior: Clip.antiAlias,
              child: child,
            ),
          );
        }
        return child;
      },
    );
  }
}

class DriverDashboardScreen extends StatefulWidget {
  const DriverDashboardScreen({super.key});

  @override
  State<DriverDashboardScreen> createState() => _DriverDashboardScreenState();
}

class _DriverDashboardScreenState extends State<DriverDashboardScreen> {
  List<DeliveryTask> _tasks = [];
  String _filter = 'All';

  final List<DeliveryTask> _defaultTasks = [
    DeliveryTask(
      id: 'DLV-101',
      customerName: 'Aarav Patel',
      phone: '+91 98250 11223',
      address: 'B-402, Shivalik Heights, Vesu, Surat',
      routeZone: 'Zone A • South',
      distance: '2.4 km',
      eta: '8 mins',
      packageInfo: 'Electronics Box (Prepaid)',
    ),
    DeliveryTask(
      id: 'DLV-102',
      customerName: 'Priya Shah',
      phone: '+91 98790 44556',
      address: '14, Green Park Society, Adajan, Surat',
      routeZone: 'Zone B • West',
      distance: '4.1 km',
      eta: '14 mins',
      packageInfo: 'Apparel Parcel (COD ₹850)',
    ),
    DeliveryTask(
      id: 'DLV-103',
      customerName: 'Rohan Desai',
      phone: '+91 99099 77889',
      address: 'Office 305, Trade Center, Ring Road, Surat',
      routeZone: 'Zone C • Central',
      distance: '5.8 km',
      eta: '20 mins',
      packageInfo: 'Important Documents (Express)',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? saved = prefs.getString('delivery_tasks_v2');
    if (saved != null) {
      final List decoded = jsonDecode(saved);
      setState(() => _tasks = decoded.map((e) => DeliveryTask.fromJson(e)).toList());
    } else {
      setState(() => _tasks = _defaultTasks);
      _saveTasks();
    }
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('delivery_tasks_v2', jsonEncode(_tasks.map((e) => e.toJson()).toList()));
    setState(() {});
  }

  Future<void> _resetDemo() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('delivery_tasks_v2');
    _loadTasks();
  }

  Widget _statBox(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(value, style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final deliveredCount = _tasks.where((t) => t.status == 'Delivered').length;
    final pendingCount = _tasks.where((t) => t.status == 'Pending' || t.status == 'In Transit').length;
    final exceptionCount = _tasks.where((t) => t.status == 'Exception').length;

    final visibleTasks = _filter == 'All' ? _tasks : _tasks.where((t) => t.status == _filter).toList();

    return Scaffold(
      body: Column(
        children: [
          // Top Gradient Header
          Container(
            padding: const EdgeInsets.fromLTRB(20, 44, 20, 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0F766E), Color(0xFF134E4A)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.circle, color: Colors.lightGreenAccent, size: 10),
                            SizedBox(width: 6),
                            Text('ONLINE • SURAT HUB', style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        SizedBox(height: 4),
                        Text('SwiftRoute Driver', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(12)),
                      child: IconButton(
                        tooltip: 'Reset Demo Tasks',
                        onPressed: _resetDemo,
                        icon: const Icon(Icons.refresh_rounded, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    _statBox('Active', '$pendingCount', Colors.amberAccent),
                    const SizedBox(width: 10),
                    _statBox('Delivered', '$deliveredCount', Colors.lightGreenAccent),
                    const SizedBox(width: 10),
                    _statBox('Issues', '$exceptionCount', Colors.redAccent),
                  ],
                ),
              ],
            ),
          ),

          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
            child: Row(
              children: ['All', 'Pending', 'In Transit', 'Delivered', 'Exception'].map((f) {
                final isSelected = _filter == f;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(f),
                    selected: isSelected,
                    selectedColor: const Color(0xFF0F766E),
                    labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black87, fontWeight: FontWeight.w600),
                    onSelected: (_) => setState(() => _filter = f),
                  ),
                );
              }).toList(),
            ),
          ),

          // Delivery List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: visibleTasks.length,
              itemBuilder: (context, index) {
                final task = visibleTasks[index];
                Color badgeColor = Colors.orange;
                if (task.status == 'Delivered') badgeColor = Colors.green;
                if (task.status == 'Exception') badgeColor = Colors.red;
                if (task.status == 'In Transit') badgeColor = Colors.blue;

                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))],
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DeliveryDetailScreen(task: task, onUpdated: _saveTasks),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('${task.id} • ${task.routeZone}',
                                  style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F766E), fontSize: 13)),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(color: badgeColor.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(8)),
                                child: Text(task.status, style: TextStyle(color: badgeColor, fontWeight: FontWeight.bold, fontSize: 12)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(task.customerName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.location_on_outlined, size: 16, color: Colors.grey),
                              const SizedBox(width: 4),
                              Expanded(child: Text(task.address, style: const TextStyle(color: Colors.black54, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis)),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Divider(height: 1, color: Color(0xFFF1F5F9)),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.schedule, size: 14, color: Color(0xFF0F766E)),
                                  const SizedBox(width: 4),
                                  Text('ETA: ${task.eta} (${task.distance})', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF0F766E))),
                                ],
                              ),
                              const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
