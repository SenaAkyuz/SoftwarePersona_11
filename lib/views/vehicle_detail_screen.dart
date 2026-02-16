import 'package:flutter/material.dart';
import 'package:first_app/models/vehicle_model.dart';

class VehicleDetailScreen extends StatefulWidget {
  final Vehicle vehicle;
  final Set<int> cartIds;
  final Set<int> favoriteIds;
  final Function(int) onFavoriteToggle;

  const VehicleDetailScreen({
    super.key,
    required this.vehicle,
    required this.cartIds,
    required this.favoriteIds,
    required this.onFavoriteToggle,
  });

  @override
  State<VehicleDetailScreen> createState() => _VehicleDetailScreenState();
}

class _VehicleDetailScreenState extends State<VehicleDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final bool isFavorite = widget.favoriteIds.contains(widget.vehicle.id);
    final bool isInCart = widget.cartIds.contains(widget.vehicle.id);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Hero(
                    tag: 'vehicle_${widget.vehicle.id}',
                    child: Container(
                      height: 300,
                      width: double.infinity,
                      color: Colors.grey.shade100,
                      child: Image.network(
                        widget.vehicle.image ?? "",
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(
                              Icons.directions_car,
                              size: 80,
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.arrow_back),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    right: 16,
                    child: GestureDetector(
                      onTap: () {
                        widget.onFavoriteToggle(widget.vehicle.id!);
                        setState(() {});
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite ? Colors.red : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.vehicle.make ?? "",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.vehicle.model ?? "",
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            widget.vehicle.year?.toString() ?? "",
                            style: TextStyle(
                              color: Colors.blue.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      widget.vehicle.formattedPrice,
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade700,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      "Açıklama",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.vehicle.description ?? "",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey.shade700,
                        height: 1.5,
                      ),
                    ),
                    if (widget.vehicle.specs != null) ...[
                      const SizedBox(height: 24),
                      const Text(
                        "Teknik Özellikler",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildSpecItem(
                        "Motor",
                        widget.vehicle.specs?.engine,
                        Icons.settings,
                      ),
                      _buildSpecItem(
                        "Şanzıman",
                        widget.vehicle.specs?.transmission,
                        Icons.compare_arrows,
                      ),
                      _buildSpecItem(
                        "Yakıt Tipi",
                        widget.vehicle.specs?.fuelType,
                        Icons.local_gas_station,
                      ),
                      _buildSpecItem(
                        "Menzil/Yakıt",
                        widget.vehicle.specs?.mileage,
                        Icons.speed,
                      ),
                      if (widget.vehicle.specs?.zeroToSixty != null)
                        _buildSpecItem(
                          "0-60 mph",
                          widget.vehicle.specs?.zeroToSixty,
                          Icons.flash_on,
                        ),
                      if (widget.vehicle.specs?.horsepower != null)
                        _buildSpecItem(
                          "Beygir Gücü",
                          widget.vehicle.specs?.horsepower,
                          Icons.power,
                        ),
                      if (widget.vehicle.specs?.towing != null)
                        _buildSpecItem(
                          "Çekme Kapasitesi",
                          widget.vehicle.specs?.towing,
                          Icons.rv_hookup,
                        ),
                    ],
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          if (isInCart) {
                            widget.cartIds.remove(widget.vehicle.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: const Text("Sepetten çıkarıldı"),
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: Colors.orange.shade600,
                                margin: const EdgeInsets.only(
                                  bottom: 80,
                                  left: 20,
                                  right: 20,
                                ),
                              ),
                            );
                          } else {
                            widget.cartIds.add(widget.vehicle.id!);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: const Text("Sepete eklendi"),
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: Colors.green.shade600,
                                margin: const EdgeInsets.only(
                                  bottom: 80,
                                  left: 20,
                                  right: 20,
                                ),
                              ),
                            );
                          }
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isInCart ? Colors.orange : Colors.black,
                        minimumSize: const Size(double.infinity, 56),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        isInCart ? "Sepetten Çıkar" : "Sepete Ekle",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSpecItem(String label, String? value, IconData icon) {
    if (value == null) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: Colors.blue.shade700,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}