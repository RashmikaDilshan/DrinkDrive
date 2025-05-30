import 'package:flutter/material.dart';
import 'package:drink_and_drive/widgets/cbtn.dart';
import 'package:drink_and_drive/widgets/ctxt.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../widgets/text_input_form.dart';

class RideTrackingPage extends StatefulWidget {
  final String jobId;
  final String driverId;

  const RideTrackingPage(
      {super.key, required this.jobId, required this.driverId});

  @override
  _RideTrackingPageState createState() => _RideTrackingPageState();
}

class _RideTrackingPageState extends State<RideTrackingPage> {
  double _rating = 0.0;
  final _commentController = TextEditingController();
  bool _jobCompleted = false;

  // Mock job data (replace with Firestore fetch)
  final Map<String, dynamic> job = {
    'pickup': '123 Main St',
    'dropoff': '456 Elm St',
    'driverName': 'Alice Smith',
    'cost': 15.0,
    'driverLatLng': const LatLng(37.7749, -122.4194),
    'passengerLatLng': const LatLng(37.7849, -122.4294),
  };

  void _completeJob() {
    setState(() {
      _jobCompleted = true;
    });
  }

  void _submitFeedback() {
    if (_rating == 0.0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please provide a rating')),
      );
      return;
    }
    // TODO: Save feedback and payment to Firestore
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Feedback submitted and payment processed')),
    );
    Navigator.pop(context); // Return to PassengerDashboard
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const CtmText(
          sampleTxt: 'Ride Tracking',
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
                target: job['passengerLatLng'] as LatLng,
                zoom: 14,
              ),
              markers: {
                Marker(
                  markerId: const MarkerId('driver'),
                  position: job['driverLatLng'] as LatLng,
                  icon: BitmapDescriptor.defaultMarkerWithHue(
                      BitmapDescriptor.hueBlue),
                ),
                Marker(
                  markerId: const MarkerId('passenger'),
                  position: job['passengerLatLng'] as LatLng,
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
                  sampleTxt: 'Driver: ${job['driverName']}',
                  sampleTxtColor: Colors.white,
                  fontSize: 16,
                ),
                CtmText(
                  sampleTxt: 'Cost: \$${job['cost'].toStringAsFixed(2)}',
                  sampleTxtColor: Colors.white,
                  fontSize: 16,
                ),
                const SizedBox(height: 20),
                CtmButton(
                  btnName: 'Contact Driver',
                  btnColor: Colors.blue,
                  onTap: () {
                    // TODO: Implement in-app messaging or call
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Contacting driver...')),
                    );
                  },
                  fontSize: 16,
                ),
                if (!_jobCompleted) ...[
                  const SizedBox(height: 10),
                  CtmButton(
                    btnName: 'Complete Job',
                    btnColor: Colors.green,
                    onTap: _completeJob,
                    fontSize: 16,
                  ),
                ],
                if (_jobCompleted) ...[
                  const SizedBox(height: 20),
                  const CtmText(
                    sampleTxt: 'Rate Your Ride',
                    sampleTxtColor: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  Slider(
                    value: _rating,
                    min: 0.0,
                    max: 5.0,
                    divisions: 10,
                    label: _rating.toStringAsFixed(1),
                    onChanged: (value) => setState(() => _rating = value),
                    activeColor: Colors.yellow,
                  ),
                  TextInputForm(
                    hintTxt: 'Comments',
                    controller: _commentController,
                  ),
                  const SizedBox(height: 10),
                  CtmButton(
                    btnName: 'Submit Feedback & Pay',
                    btnColor: Colors.green,
                    onTap: _submitFeedback,
                    fontSize: 16,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }
}
