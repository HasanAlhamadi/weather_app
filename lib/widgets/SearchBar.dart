import 'package:flutter/material.dart';

class Searchbar extends StatefulWidget {
  const Searchbar({
    super.key,
    required this.onCityNameChanged,
    required this.fetchWeather,
  });

  final Function(String) onCityNameChanged;
  final VoidCallback fetchWeather;

  @override
  State<Searchbar> createState() => _SearchbarState();
}

class _SearchbarState extends State<Searchbar> {
  final _cityNameController = TextEditingController();

  @override
  void dispose() {
    _cityNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    // On wide screens, constrain the search bar width and center it
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: Padding(
          padding: const EdgeInsets.only(
            top: 70,
            left: 20,
            right: 20,
            bottom: 20,
          ),
          child: TextField(
            controller: _cityNameController,
            onChanged: (value) {
              widget.onCityNameChanged(value);
            },
            style: TextStyle(color: colors.onSurface),
            textInputAction: TextInputAction.search,
            onSubmitted: (value) => widget.fetchWeather(),
            decoration: InputDecoration(
              suffix: Icon(Icons.search, color: colors.onSurface),
              hintStyle: TextStyle(color: colors.onSurface),
              hintText: 'SEARCH',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: colors.onSurface),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: colors.onSurface),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: colors.onSurface),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
