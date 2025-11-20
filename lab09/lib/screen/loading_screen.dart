import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'location_screen.dart';

const apiKey = '83bb591df50b308a498131e31cace594'; // 🔑 Thay bằng API key thật
const openWeatherURL = 'https://api.openweathermap.org/data/2.5/weather';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();
    getLocationAndWeather();
  }

  Future<void> getLocationAndWeather() async {
    try {
      // Lấy vị trí hiện tại
      LocationPermission permission = await Geolocator.requestPermission();
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.low);

      // Gọi API OpenWeatherMap
      var url =
          '$openWeatherURL?lat=${position.latitude}&lon=${position.longitude}&appid=$apiKey&units=metric';
      var response = await http.get(Uri.parse(url));
      var weatherData = jsonDecode(response.body);

      // Chuyển sang màn hình chính
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return LocationScreen(weatherData: weatherData);
      }));
    } catch (e) {
      print('Lỗi lấy thời tiết: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: CircularProgressIndicator(
          color: Colors.blueAccent,
        ),
      ),
    );
  }
}
