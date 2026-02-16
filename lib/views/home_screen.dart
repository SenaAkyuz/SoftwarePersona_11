import 'package:flutter/material.dart';
import 'package:first_app/models/vehicle_model.dart';
import 'package:first_app/services/api_service.dart';
import 'package:first_app/components/vehicle_card.dart';
import 'package:first_app/views/vehicle_detail_screen.dart';
import 'package:first_app/views/cart_screen.dart';
import 'package:first_app/views/favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();
  final ApiService apiService = ApiService();

  bool isLoading = false;
  String errorMessage = "";
  List<Vehicle> allVehicles = [];
  List<Vehicle> filteredVehicles = [];
  Set<int> cartIds = {};
  Set<int> favoriteIds = {};

  Future<void> fetchVehicles() async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = "";
      });
      VehicleModel data = await apiService.fetchVehicles();
      setState(() {
        allVehicles = data.data ?? [];
        filteredVehicles = allVehicles;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Araçlar yüklenemedi.";
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void filterVehicles(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredVehicles = allVehicles;
      } else {
        filteredVehicles = allVehicles.where((vehicle) {
          final makeModel = '${vehicle.make} ${vehicle.model}'.toLowerCase();
          return makeModel.contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  void toggleFavorite(int vehicleId) {
    setState(() {
      if (favoriteIds.contains(vehicleId)) {
        favoriteIds.remove(vehicleId);
      } else {
        favoriteIds.add(vehicleId);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    fetchVehicles();
    searchController.addListener(() {
      filterVehicles(searchController.text);
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Araçlar",
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      Stack(
                        children: [
                          IconButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => FavoritesScreen(
                                    vehicles: allVehicles,
                                    favoriteIds: favoriteIds,
                                    onFavoriteToggle: toggleFavorite,
                                  ),
                                ),
                              ).then((_) => setState(() {}));
                            },
                            icon: const Icon(Icons.favorite_border),
                          ),
                          if (favoriteIds.isNotEmpty)
                            Positioned(
                              right: 8,
                              top: 8,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                constraints: const BoxConstraints(
                                  minWidth: 18,
                                  minHeight: 18,
                                ),
                                child: Center(
                                  child: Text(
                                    '${favoriteIds.length}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      Stack(
                        children: [
                          IconButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CartScreen(
                                    vehicles: allVehicles,
                                    cartIds: cartIds,
                                  ),
                                ),
                              ).then((_) => setState(() {}));
                            },
                            icon: const Icon(Icons.shopping_cart_outlined),
                          ),
                          if (cartIds.isNotEmpty)
                            Positioned(
                              right: 8,
                              top: 8,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.blue.shade700,
                                  shape: BoxShape.circle,
                                ),
                                constraints: const BoxConstraints(
                                  minWidth: 18,
                                  minHeight: 18,
                                ),
                                child: Center(
                                  child: Text(
                                    '${cartIds.length}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 4),
              const Text(
                "Hayalinizdeki aracı bulun",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: TextField(
                  controller: searchController,
                  decoration: const InputDecoration(
                    hintText: "Araç ara...",
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (isLoading)
                const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (errorMessage.isNotEmpty)
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Colors.red,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          errorMessage,
                          style: const TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: fetchVehicles,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                          ),
                          child: const Text(
                            "Tekrar Dene",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else if (filteredVehicles.isEmpty)
                const Expanded(
                  child: Center(
                    child: Text(
                      "Araç bulunamadı",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  ),
                )
              else
                Expanded(
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: filteredVehicles.length,
                    itemBuilder: (context, index) {
                      final vehicle = filteredVehicles[index];
                      return GestureDetector(
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => VehicleDetailScreen(
                                vehicle: vehicle,
                                cartIds: cartIds,
                                favoriteIds: favoriteIds,
                                onFavoriteToggle: toggleFavorite,
                              ),
                            ),
                          );
                          setState(() {});
                        },
                        child: VehicleCard(
                          vehicle: vehicle,
                          isFavorite: favoriteIds.contains(vehicle.id),
                          onFavoriteToggle: () => toggleFavorite(vehicle.id!),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}