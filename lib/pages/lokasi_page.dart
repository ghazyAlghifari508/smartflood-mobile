import 'package:flutter/material.dart';
import '../models/location_model.dart';

class LokasiPage extends StatelessWidget {
  const LokasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Static Dummy Data
    final List<LocationModel> locations = [
      LocationModel(
        name: 'Sungai Citarum',
        district: 'Baleendah',
        status: 'Rawan Tinggi',
      ),
      LocationModel(
        name: 'Sungai Cisangkuy',
        district: 'Dayeuhkolot',
        status: 'Rawan Sedang',
      ),
      LocationModel(
        name: 'Sungai Citepus',
        district: 'Bojongsoang',
        status: 'Rawan Rendah',
      ),
      LocationModel(
        name: 'Sungai Cikeruh',
        district: 'Cileunyi',
        status: 'Rawan Sedang',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Lokasi Sensor Banjir')),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: locations.length,
        itemBuilder: (context, index) {
          final loc = locations[index];
          final color = _getStatusColor(loc.status);

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.location_on_outlined,
                      color: color,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          loc.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.map_outlined,
                              size: 14,
                              color: Colors.grey,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              loc.district,
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  _buildStatusBadge(loc.status, color),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatusBadge(String status, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        status.split(' ')[1], // Display only 'Tinggi', 'Sedang', etc.
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    if (status.contains('Tinggi')) return const Color(0xFFE53935);
    if (status.contains('Sedang')) return const Color(0xFFFB8C00);
    return const Color(0xFF43A047);
  }
}
