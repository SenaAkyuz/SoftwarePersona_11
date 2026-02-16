import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:first_app/models/vehicle_model.dart';

class ApiService {
  static const baseUrl = "https://www.wantapi.com/vehicles.php";

  Future<VehicleModel> fetchVehicles() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return VehicleModel.fromJson(data);
    } else {
      throw Exception("API'ye erişimde hata oluştu.");
    }
  }
}