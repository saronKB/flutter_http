import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/api_constants.dart';
import '../models/water_entry_model.dart';

class WaterRemoteDataSource {
  final baseUrl = ApiConstants.baseUrl;

  Future<List<WaterEntryModel>> fetchAll() async {
    final res = await http.get(Uri.parse('$baseUrl/'));
    final data = jsonDecode(res.body);
    return (data as List).map((e) => WaterEntryModel.fromJson(e)).toList();
  }

  Future<void> add(WaterEntryModel model) async {
    await http.post(
      Uri.parse('$baseUrl/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(model.toJson()),
    );
  }

  Future<void> update(String id, WaterEntryModel model) async {
    await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(model.toJson()),
    );
  }

  Future<void> delete(String id) async {
    await http.delete(Uri.parse('$baseUrl/$id'));
  }
}
