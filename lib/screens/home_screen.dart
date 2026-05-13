import 'package:flutter/material.dart';
import '../models/task.dart';
import '../screens/task_detail_screen.dart';
import '../screens/add_task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Review Jurnal Ekonomi',
      category: TaskCategory.kuliah,
      time: const TimeOfDay(hour: 14, minute: 0),
      deadline: DateTime.now(),
      isCompleted: false,
      description: 'Review jurnal ekonomi untuk mata kuliah makroekonomi.',
      progress: 30,
    ),
    Task(
      id: '2',
      title: 'Flutter',
      category: TaskCategory.harian,
      time: const TimeOfDay(hour: 17, minute: 0),
      deadline: DateTime.now(),
      isCompleted: false,
      description: 'Buatlah aplikasi Reminder Tugas yang digunakan untuk mencatat dan mengelola daftar tugas harian atau tugas kuliah. Aplikasi dapat digunakan untuk: Menambahkan tugas, Melihat detail tugas',
      progress: 0,
    ),
    Task(
      id: '3',
      title: 'pemograman Dart',
      category: TaskCategory.penting,
      deadline: DateTime.now(),
      isCompleted: false,
      description: 'membuat aplikasi menggunakan pemograman Dart',
      progress: 0,
    ),
    Task(
      id: '4',
      title: 'Laporan Akhir Praktikum Jaringan Komputer: Analisis Topologi Star & Mesh',
      category: TaskCategory.kuliah,
      deadline: DateTime(2023, 10, 27),
      time: const TimeOfDay(hour: 23, minute: 59),
      isCompleted: false,
      description:
          'Selesaikan laporan akhir praktikum modul 4 tentang analisis perbandingan antara topologi Star dan Mesh dalam lingkungan simulasi Cisco Packet Tracer. Pastikan untuk menyertakan screenshot dari hasil pengujian ping, diagram struktur jaringan, serta tabel perbandingan latency dan throughput.\n\nLaporan harus dikumpulkan dalam format PDF dengan penamaan file: NIM_Nama_Modul4.pdf. Jangan lupa untuk memeriksa kembali bagian kesimpulan dan daftar pustaka sebelum mengunggah.',
      progress: 65,
      attachmentName: 'Panduan_Laporan.pdf',
    ),
    Task(
      id: '5',
      title: 'Beli Bahan Praktikum',
      category: TaskCategory.pribadi,
      deadline: DateTime.now().subtract(const Duration(days: 1)),
      isCompleted: true,
      description: '',
      progress: 100,
    ),
  ];

  int get _completedCount => _tasks.where((t) => t.isCompleted).length;
  int get _totalCount => _tasks.length;
  double get _progress => _totalCount > 0 ? _completedCount / _totalCount : 0;

  List<Task> get _pendingTasks => _tasks.where((t) => !t.isCompleted).toList();

  void _toggleTask(String id) {
    setState(() {
      final index = _tasks.indexWhere((t) => t.id == id);
      if (index != -1) {
        _tasks[index].isCompleted = !_tasks[index].isCompleted;
      }
    });
  }

  void _addTask(Task task) {
    setState(() {
      _tasks.add(task);
    });
  }

  void _deleteTask(String id) {
    setState(() {
      _tasks.removeWhere((t) => t.id == id);
    });
  }

  String _getGreetingMessage() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Selamat Pagi!';
    if (hour < 15) return 'Selamat Siang!';
    if (hour < 18) return 'Selamat Sore!';
    return 'Selamat Malam!';
  }

  String _getMotivationMessage() {
    if (_progress >= 1.0) return 'Luar Biasa!';
    if (_progress >= 0.7) return 'Hampir Selesai!';
    if (_progress >= 0.4) return 'Terus Semangat!';
    return 'Ayo Mulai!';
  }

  String _getRemainingMessage() {
    final remaining = _totalCount - _completedCount;
    if (remaining == 0) return 'Semua selesai!';
    if (remaining == 1) return 'Satu lagi!';
    return '$remaining lagi!';
  }

  bool _isOverdue(Task task) {
    if (task.deadline == null) return false;
    final now = DateTime.now();
    return task.deadline!.isBefore(DateTime(now.year, now.month, now.day)) &&
        !task.isCompleted;
  }

  bool _isDueToday(Task task) {
    if (task.deadline == null) return false;
    final now = DateTime.now();
    final d = task.deadline!;
    return d.year == now.year && d.month == now.month && d.day == now.day;
  }

  String _formatTime(TimeOfDay? t) {
    if (t == null) return '';
    final h = t.hour.toString().padLeft(2, '0');
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Icon(Icons.menu, color: const Color(0xFF2563EB), size: 28),
        ),
        title: const Text(
          'TaskFlow',
          style: TextStyle(
            color: Color(0xFF2563EB),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: const Color(0xFFE2E8F0), height: 1),
        ),
      ),
      body: _selectedIndex == 0
          ? _buildTasksTab()
          : _selectedIndex == 1
              ? _buildCalendarTab()
              : _buildSettingsTab(),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              onPressed: () async {
                final result = await Navigator.push<Task>(
                  context,
                  MaterialPageRoute(builder: (_) => const AddTaskScreen()),
                );
                if (result != null) _addTask(result);
              },
              backgroundColor: const Color(0xFF2563EB),
              child: const Icon(Icons.add, color: Colors.white, size: 28),
            )
          : null,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
          color: Colors.white,
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (i) => setState(() => _selectedIndex = i),
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF2563EB),
          unselectedItemColor: const Color(0xFF94A3B8),
          elevation: 0,
          items: [
            BottomNavigationBarItem(
              icon: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                decoration: _selectedIndex == 0
                    ? BoxDecoration(
                        color: const Color(0xFF2563EB),
                        borderRadius: BorderRadius.circular(20),
                      )
                    : null,
                child: Icon(
                  Icons.check_box_outlined,
                  color: _selectedIndex == 0 ? Colors.white : const Color(0xFF94A3B8),
                ),
              ),
              label: 'Tasks',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month_outlined),
              label: 'Calendar',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTasksTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Text(
            'Halo, ${_getGreetingMessage()}',
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Kamu punya ${_pendingTasks.length} tugas yang menunggu hari ini.',
            style: const TextStyle(fontSize: 15, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 20),

          // Progress Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2563EB), Color(0xFF3B82F6)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'PROGRES HARI INI',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _getMotivationMessage(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$_completedCount dari $_totalCount tugas selesai.',
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: _progress,
                    backgroundColor: Colors.white30,
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${(_progress * 100).toInt()}% Selesai',
                      style: const TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    Text(
                      _getRemainingMessage(),
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Tugas Mendatang',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Lihat Semua',
                  style: TextStyle(color: Color(0xFF2563EB), fontSize: 14),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          ..._pendingTasks.map((task) => _buildTaskCard(task)),
        ],
      ),
    );
  }

  Widget _buildTaskCard(Task task) {
    final isToday = _isDueToday(task);
    final isOverdue = _isOverdue(task);

    return GestureDetector(
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TaskDetailScreen(
              task: task,
              onComplete: () => _toggleTask(task.id),
              onDelete: () => _deleteTask(task.id),
            ),
          ),
        );
        setState(() {});
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border(
            left: BorderSide(color: task.category.borderColor, width: 4),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => _toggleTask(task.id),
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFFCBD5E1), width: 2),
                    color: task.isCompleted ? const Color(0xFF2563EB) : Colors.transparent,
                  ),
                  child: task.isCompleted
                      ? const Icon(Icons.check, size: 14, color: Colors.white)
                      : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: task.category.color,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            task.category.label,
                            style: TextStyle(
                              color: task.category.textColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        if (task.time != null) ...[
                          const SizedBox(width: 8),
                          Icon(Icons.access_time, size: 14, color: const Color(0xFF94A3B8)),
                          const SizedBox(width: 3),
                          Text(
                            _formatTime(task.time),
                            style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
                          ),
                        ],
                        if (isOverdue || isToday) ...[
                          const SizedBox(width: 8),
                          Icon(
                            Icons.warning_amber_rounded,
                            size: 14,
                            color: isOverdue ? const Color(0xFFDC2626) : const Color(0xFFEA580C),
                          ),
                          const SizedBox(width: 3),
                          Text(
                            isOverdue ? 'Terlambat' : 'Hari Ini',
                            style: TextStyle(
                              fontSize: 12,
                              color: isOverdue ? const Color(0xFFDC2626) : const Color(0xFFEA580C),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              Icon(Icons.more_vert, color: const Color(0xFF94A3B8), size: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalendarTab() {
    return const Center(
      child: Text('Kalender (Coming Soon)', style: TextStyle(color: Color(0xFF64748B))),
    );
  }

  Widget _buildSettingsTab() {
    return const Center(
      child: Text('Pengaturan (Coming Soon)', style: TextStyle(color: Color(0xFF64748B))),
    );
  }
}