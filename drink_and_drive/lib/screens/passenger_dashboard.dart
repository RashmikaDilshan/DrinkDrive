import 'package:flutter/material.dart';
import 'package:drink_and_drive/widgets/cbtn.dart';
import 'package:drink_and_drive/widgets/ctxt.dart';
import 'package:drink_and_drive/screens/ride_tracking_page.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';

class PassengerDashboard extends StatefulWidget {
  const PassengerDashboard({super.key});

  @override
  _PassengerDashboardState createState() => _PassengerDashboardState();
}

class _PassengerDashboardState extends State<PassengerDashboard> {
  final _pickupController = TextEditingController();
  final _dropoffController = TextEditingController();

  // Mock driver data (replace with Firestore fetch)
  final List<Map<String, dynamic>> drivers = [
    {
      'id': 'driver1',
      'name': 'Alice Smith',
      'photo': 'lib/assets/driverLogo.png',
      'rating': 4.8,
      'cost': 15.0,
    },
    {
      'id': 'driver2',
      'name': 'Bob Johnson',
      'photo': 'lib/assets/driverLogo.png',
      'rating': 4.5,
      'cost': 18.0,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const CtmText(
          sampleTxt: 'Passenger Dashboard',
          sampleTxtColor: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CtmText(
              sampleTxt: 'Book a Ride',
              sampleTxtColor: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            const SizedBox(height: 16),
            // Pickup location (Google Places autocomplete)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(70),
              ),
              child: GooglePlaceAutoCompleteTextField(
                textEditingController: _pickupController,
                googleAPIKey:
                    'YOUR_GOOGLE_API_KEY', // Replace with actual API key
                inputDecoration: InputDecoration(
                  hintText: 'Pickup Location',
                  hintStyle: const TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  border: InputBorder.none,
                ),
                debounceTime: 800,
                isLatLngRequired: true,
                getPlaceDetailWithLatLng: (Prediction prediction) {
                  _pickupController.text = prediction.description ?? '';
                  // TODO: Store lat/lng for Firestore
                },
                itemClick: (Prediction prediction) {
                  _pickupController.text = prediction.description ?? '';
                  _pickupController.selection = TextSelection.fromPosition(
                    TextPosition(offset: _pickupController.text.length),
                  );
                },
                textStyle: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
            const SizedBox(height: 16),
            // Drop-off location
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(70),
              ),
              child: GooglePlaceAutoCompleteTextField(
                textEditingController: _dropoffController,
                googleAPIKey:
                    'YOUR_GOOGLE_API_KEY', // Replace with actual API key
                inputDecoration: InputDecoration(
                  hintText: 'Drop-off Location',
                  hintStyle: const TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  border: InputBorder.none,
                ),
                debounceTime: 800,
                isLatLngRequired: true,
                getPlaceDetailWithLatLng: (Prediction prediction) {
                  _dropoffController.text = prediction.description ?? '';
                  // TODO: Store lat/lng for Firestore
                },
                itemClick: (Prediction prediction) {
                  _dropoffController.text = prediction.description ?? '';
                  _dropoffController.selection = TextSelection.fromPosition(
                    TextPosition(offset: _dropoffController.text.length),
                  );
                },
                textStyle: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
            const SizedBox(height: 20),
            CtmButton(
              btnName: 'Find Driver',
              btnColor: const Color.fromARGB(82, 91, 91, 90),
              onTap: () {
                if (_pickupController.text.isEmpty ||
                    _dropoffController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content:
                          Text('Please select pickup and drop-off locations'),
                    ),
                  );
                  return;
                }
                // TODO: Submit job to Firestore
                setState(() {}); // Refresh to show drivers
              },
              fontSize: 20,
            ),
            const SizedBox(height: 20),
            const CtmText(
              sampleTxt: 'Nearby Drivers',
              sampleTxtColor: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: drivers.length,
                itemBuilder: (context, index) {
                  final driver = drivers[index];
                  return Card(
                    color: Colors.grey[800],
                    margin: const EdgeInsets.symmetric(vertical: 8.0),
                    child: ListTile(
                      leading: Image.asset(
                        driver['photo'],
                        width: 50,
                        height: 50,
                      ),
                      title: CtmText(
                        sampleTxt: driver['name'],
                        sampleTxtColor: Colors.white,
                        fontSize: 16,
                      ),
                      subtitle: CtmText(
                        sampleTxt:
                            'Rating: ${driver['rating'].toStringAsFixed(1)} | Cost: \$${driver['cost'].toStringAsFixed(2)}',
                        sampleTxtColor: Colors.white70,
                        fontSize: 14,
                      ),
                      onTap: () {
                        // TODO: Update job with selected driver in Firestore
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RideTrackingPage(
                              jobId: 'job_${driver['id']}',
                              driverId: driver['id'],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pickupController.dispose();
    _dropoffController.dispose();
    super.dispose();
  }
}
