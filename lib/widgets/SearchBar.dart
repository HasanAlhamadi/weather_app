import 'package:flutter/material.dart';

class Searchbar extends StatelessWidget {
  Searchbar(
      {super.key, required this.onCityNameChanged, required this.fetchWeather});

  final _cityNameController = TextEditingController();
  final Function(String) onCityNameChanged;
  final VoidCallback fetchWeather;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 70, left: 20, right: 20, bottom: 20),
      child: TextField(
        controller: _cityNameController,
        onChanged: (value) {
          onCityNameChanged(value);
        },
        style: const TextStyle(color: Colors.white),
        textInputAction: TextInputAction.search,
        onSubmitted: (value) => fetchWeather(),
        decoration: InputDecoration(
          suffix: const Icon(Icons.search, color: Colors.white),
          hintStyle: const TextStyle(color: Colors.white),
          hintText: 'SEARCH',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.white),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.white),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
