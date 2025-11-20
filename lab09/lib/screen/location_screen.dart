import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

const apiKey = '83bb591df50b308a498131e31cace594';
const openWeatherURL = 'https://api.openweathermap.org/data/2.5/weather';

class LocationScreen extends StatefulWidget {
  final dynamic weatherData;
  const LocationScreen({super.key, this.weatherData});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  late double temperature;
  late String cityName;
  late String description;
  final TextEditingController cityController = TextEditingController();

  @override
  void initState() {
    super.initState();
    updateUI(widget.weatherData);
  }

  void updateUI(dynamic data) {
    if (data == null) return;
    setState(() {
      temperature = data['main']['temp'];
      cityName = data['name'];
      description = data['weather'][0]['description'];
    });
  }

  Future<void> getCityWeather(String city) async {
    var url = '$openWeatherURL?q=$city&appid=$apiKey&units=metric';
    var response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      var weatherData = jsonDecode(response.body);
      updateUI(weatherData);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Không tìm thấy thành phố!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('images/background.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        constraints: const BoxConstraints.expand(),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: cityController,
                  decoration: InputDecoration(
                    hintText: 'Nhập tên thành phố...',
                    filled: true,
                    fillColor: Colors.white24,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.search),
                      onPressed: () {
                        getCityWeather(cityController.text);
                      },
                    ),
                  ),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              Column(
                children: [
                  Text(
                    '${temperature.toStringAsFixed(1)}°C',
                    style: const TextStyle(
                      fontSize: 80.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    cityName,
                    style: const TextStyle(fontSize: 40.0, color: Colors.white70),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 24.0, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
