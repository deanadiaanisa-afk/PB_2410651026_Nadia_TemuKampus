import 'package:flutter/material.dart';
import '../models/task_item.dart';
import '../services/task_api_service.dart';

class ApiTaskPage extends StatefulWidget {
  const ApiTaskPage({super.key});

  @override
  State<ApiTaskPage> createState() => _ApiTaskPageState();
}

class _ApiTaskPageState extends State<ApiTaskPage> {
  final TaskApiService _apiService = TaskApiService();
  late Future<List<TaskItem>> _futureTasks;

  @override
  void initState() {
    super.initState();
    _futureTasks = _apiService.fetchTasksFromApi();
  }

  void _reloadData() {
    setState(() {
      _futureTasks = _apiService.fetchTasksFromApi();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data API Extension v1.1'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat Ulang',
            onPressed: _reloadData,
          ),
        ],
      ),
      body: FutureBuilder<List<TaskItem>>(
        future: _futureTasks,
        builder: (context, snapshot) {
          // 1. LOADING STATE
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 12),
                  Text('Memuat data dari server...'),
                ],
              ),
            );
          }

          // 2. ERROR STATE
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.wifi_off, size: 48, color: Colors.red),
                    const SizedBox(height: 12),
                    Text(
                      snapshot.error.toString().replaceFirst('Exception: ', ''),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _reloadData,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            );
          }

          // 3. EMPTY STATE
          final tasks = snapshot.data ?? [];
          if (tasks.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inbox, size: 48, color: Colors.grey),
                  SizedBox(height: 12),
                  Text('Belum ada data tersedia.'),
                ],
              ),
            );
          }

          // 4. DATA STATE
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: tasks.length,
            separatorBuilder: (_, _) => const Divider(),
            itemBuilder: (context, index) {
              final task = tasks[index];
              return ListTile(
                leading: CircleAvatar(child: Text('${task.id}')),
                title: Text(
                  task.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(task.description),
              );
            },
          );
        },
      ),
    );
  }
}