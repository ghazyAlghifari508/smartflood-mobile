import 'package:flutter/material.dart';
import '../models/report_model.dart';

class LaporanPage extends StatelessWidget {
  const LaporanPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Static Dummy Data
    final List<ReportModel> reports = [
      ReportModel(
        location: 'Sungai Citarum',
        height: '120 cm',
        status: 'Siaga 1',
        time: '12-11-2025 08:30',
      ),
      ReportModel(
        location: 'Sungai Cisangkuy',
        height: '80 cm',
        status: 'Siaga 3',
        time: '12-11-2025 09:15',
      ),
    ];

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Laporan Banjir'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Terbaru', icon: Icon(Icons.new_releases)),
              Tab(text: 'Riwayat', icon: Icon(Icons.history)),
            ],
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
          ),
        ),
        body: TabBarView(
          children: [
            _buildListView(reports),
            const Center(child: Text('Belum ada riwayat laporan')),
          ],
        ),
      ),
    );
  }

  Widget _buildListView(List<ReportModel> reports) {
    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: reports.length,
      itemBuilder: (context, index) {
        final report = reports[index];
        return Card(
          child: ListTile(
            title: Text(
              report.location,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ketinggian: ${report.height}'),
                Text('Waktu: ${report.time}'),
              ],
            ),
            trailing: Text(
              report.status,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: report.status == 'Siaga 1' ? Colors.red : Colors.orange,
              ),
            ),
          ),
        );
      },
    );
  }
}
