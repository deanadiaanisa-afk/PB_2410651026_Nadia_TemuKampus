import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import '../models/task_item.dart';

class TaskApiService {
  final String endpointUrl = 'https://jsonplaceholder.typicode.com/todos';

  // Sumber Utama: REST API Publik (NORMAL)
  Future<List<TaskItem>> fetchTasksFromApi() async {
    try {
      final response = await http
          .get(Uri.parse(endpointUrl))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final decodedData = jsonDecode(response.body);
        if (decodedData is List) {
          return decodedData
              .take(10)
              .map((item) => TaskItem.fromJson(item as Map<String, dynamic>))
              .toList();
        } else {
          throw Exception('Format response JSON tidak berbentuk List.');
        }
      } else {
        throw Exception('Server merespons dengan kode ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Gagal memuat data dari API. Periksa koneksi internet Anda.');
    }
  }

  // Sumber Alternatif: Local JSON (jika offline)
  Future<List<TaskItem>> fetchTasksFromLocalJson() async {
    try {
      final String rawJson =
          await rootBundle.loadString('assets/data/tasks.json');
      final decodedData = jsonDecode(rawJson);
      if (decodedData is List) {
        return decodedData
            .map((item) => TaskItem.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Format local JSON bukan List.');
      }
    } catch (e) {
      throw Exception('Gagal membaca file local JSON.');
    }
  }
}