import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  // Dùng API key từ ảnh của bạn
  final String apiKey = '911b8b73f5bc36157f13920d660bcfc3';
  final String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  Future<WeatherModel> getWeather(String cityName) async {
    try {
      // Tạo URL với các tham số
      final url = Uri.parse(
        '$baseUrl?q=$cityName&appid=$apiKey&units=metric&lang=vi'
      );

      print('Đang gọi API: $url'); // Debug

      final response = await http.get(url);

      print('Status code: ${response.statusCode}'); // Debug
      print('Response body: ${response.body}'); // Debug

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return WeatherModel.fromJson(data);
      } else if (response.statusCode == 404) {
        throw Exception('Không tìm thấy thành phố');
      } else if (response.statusCode == 401) {
        throw Exception('API key không hợp lệ hoặc chưa được kích hoạt');
      } else {
        throw Exception('Lỗi: ${response.statusCode}');
      }
    } catch (e) {
      if (e.toString().contains('SocketException') || 
          e.toString().contains('Failed host lookup')) {
        throw Exception('Không có kết nối mạng');
      }
      throw Exception('Lỗi: ${e.toString()}');
    }
  }
}