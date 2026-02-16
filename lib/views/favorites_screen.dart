import 'package:flutter/material.dart';
import 'package:first_app/models/vehicle_model.dart';
import 'package:first_app/components/vehicle_card.dart';
import 'package:first_app/views/vehicle_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  final List<Vehicle> vehicles;
  final Set<int> favoriteIds;
  final Function(int) onFavoriteToggle;

  const FavoritesScreen({
    super.key,
    required this.vehicles,
    required this.favoriteIds,
    required this.onFavoriteToggle,
  });

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    final favoriteVehicles = widget.vehicles
        .where((vehicle) => widget.favoriteIds.contains(vehicle.id))
        .toList();

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          "Favorilerim",
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: favoriteVehicles.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.favorite_border,
                      size: 80,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Henüz favori eklemediniz",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              )
            : GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.75,
                ),
                itemCount: favoriteVehicles.length,
                itemBuilder: (context, index) {
                  final vehicle = favoriteVehicles[index];
                  return GestureDetector(
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => VehicleDetailScreen(
                            vehicle: vehicle,
                            cartIds: {},
                            favoriteIds: widget.favoriteIds,
                            onFavoriteToggle: widget.onFavoriteToggle,
                          ),
                        ),
                      );
                      setState(() {});
                    },
                    child: VehicleCard(
                      vehicle: vehicle,
                      isFavorite: true,
                      onFavoriteToggle: () {
                        setState(() {
                          widget.onFavoriteToggle(vehicle.id!);
                        });
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }
}