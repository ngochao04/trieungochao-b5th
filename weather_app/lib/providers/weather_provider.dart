import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherService _weatherService = WeatherService();
  WeatherModel? _weather;
  bool _isLoading = false;
  String? _error;
  String _lastCity = '';

  WeatherModel? get weather => _weather;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get lastCity => _lastCity;

  // Tải thành phố đã lưu
  Future<void> loadLastCity() async {
    final prefs = await SharedPreferences.getInstance();
    _lastCity = prefs.getString('last_city') ?? '';
    
    if (_lastCity.isNotEmpty) {
      await fetchWeather(_lastCity);
    }
    notifyListeners();
  }

  // Lưu thành phố
  Future<void> _saveCity(String city) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('last_city', city);
    _lastCity = city;
  }

  // Lấy dữ liệu thời tiết
  Future<void> fetchWeather(String cityName) async {
    if (cityName.isEmpty) {
      _error = 'Vui lòng nhập tên thành phố';
      notifyListeners();
      return;
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _weather = await _weatherService.getWeather(cityName);
      await _saveCity(cityName);
      _error = null;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      _weather = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}