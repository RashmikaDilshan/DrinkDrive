import 'package:flutter/material.dart';
import 'package:drink_and_drive/widgets/cbtn.dart';
import 'package:drink_and_drive/widgets/ctxt.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class JobPage extends StatelessWidget {
  final String jobId;

  // Removed 'const' from constructor
  JobPage({super.key, required this.jobId});

  // Mock job data (replace with Firestore fetch)
  final Map<String, dynamic> job = {
    'pickup': '123 Main St',
    'dropoff': '456 Elm St',
    'customerName': 'John Doe',
    'payment': 15.0,
    'pickupLatLng': const LatLng(37.7749, -122.4194),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const CtmText(
          sampleTxt: 'Job Details',
          sampleTxtColor: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Map (placeholder, requires Google Maps API key)
          SizedBox(
            height: 300,
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: job['pickupLatLng'] as LatLng,
                zoom: 14,
              ),
              markers: {
                Marker(
                  markerId: const MarkerId('pickup'),
                  position: job['pickupLatLng'] as LatLng,
                ),
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CtmText(
                  sampleTxt: 'Pickup: ${job['pickup']}',
                  sampleTxtColor: Colors.white,
                  fontSize: 16,
                ),
                CtmText(
                  sampleTxt: 'Drop-off: ${job['dropoff']}',
                  sampleTxtColor: Colors.white,
                  fontSize: 16,
                ),
                CtmText(
                  sampleTxt: 'Customer: ${job['customerName']}',
                  sampleTxtColor: Colors.white,
                  fontSize: 16,
                ),
                CtmText(
                  sampleTxt: 'Payment: \$${job['payment'].toStringAsFixed(2)}',
                  sampleTxtColor: Colors.white,
                  fontSize: 16,
                ),
                const SizedBox(height: 20),
                CtmButton(
                  btnName: 'Contact Customer',
                  btnColor: Colors.blue,
                  onTap: () {
                    // TODO: Implement in-app messaging or call
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Contacting customer...')),
                    );
                  },
                  fontSize: 16,
                ),
                const SizedBox(height: 10),
                CtmButton(
                  btnName: 'Exit Job',
                  btnColor: Colors.red,
                  onTap: () {
                    // TODO: Update job status in Firestore
                    Navigator.pop(context);
                  },
                  fontSize: 16,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
