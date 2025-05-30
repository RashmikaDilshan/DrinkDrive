import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:drink_and_drive/widgets/cbtn.dart';
import 'package:drink_and_drive/widgets/ctxt.dart';
import 'package:drink_and_drive/screens/ride_tracking_page.dart';

class PassengerDashboard extends StatefulWidget {
  const PassengerDashboard({super.key});

  @override
  _PassengerDashboardState createState() => _PassengerDashboardState();
}

class _PassengerDashboardState extends State<PassengerDashboard> {
  final _pickupController = TextEditingController();
  final _dropoffController = TextEditingController();
  GeoPoint? _pickupLatLng;
  GeoPoint? _dropoffLatLng;
  bool _isLoading = false;
  List<Map<String, dynamic>> _drivers = [];
  String? _selectedDriverId;

  @override
  void initState() {
    super.initState();
    _fetchDrivers();
  }

  // Fetch nearby drivers from Firestore
  Future<void> _fetchDrivers() async {
    setState(() => _isLoading = true);
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('users')
          .where('role', isEqualTo: 'driver')
          .get();
      setState(() {
        _drivers = snapshot.docs.map((doc) {
          final data = doc.data();
          return {
            'id': doc.id,
            'name': data['username'] ?? 'Unknown',
            'photo': data['driverPhotoUrl'] ?? 'lib/assets/driverLogo.png',
            'rating': data['rating']?.toDouble() ?? 4.0,
            'cost': 15.0 +
                (doc.id.hashCode % 10), // Mock cost; replace with real logic
          };
        }).toList();
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error fetching drivers: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // Submit job to Firestore
  Future<void> _submitJob() async {
    if (_pickupController.text.isEmpty || _dropoffController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Please select pickup and drop-off locations')),
      );
      return;
    }
    if (_pickupLatLng == null || _dropoffLatLng == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Location coordinates not available')),
      );
      return;
    }
    if (_selectedDriverId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a driver')),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception('User not logged in');

      final jobRef = await FirebaseFirestore.instance.collection('jobs').add({
        'passengerId': user.uid,
        'driverId': _selectedDriverId,
        'pickupLocation': _pickupLatLng,
        'pickupAddress': _pickupController.text,
        'dropoffLocation': _dropoffLatLng,
        'dropoffAddress': _dropoffController.text,
        'paymentAmount':
            _drivers.firstWhere((d) => d['id'] == _selectedDriverId)['cost'] *
                100,
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
      });

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RideTrackingPage(
            jobId: jobRef.id,
            driverId: _selectedDriverId!,
          ),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error booking ride: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // Show driver selection modal
  void _showDriverSelectionModal(Map<String, dynamic> driver) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Image.asset(
                driver['photo'],
                width: 80,
                height: 80,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.person,
                  size: 80,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 8),
            CtmText(
              sampleTxt: driver['name'],
              sampleTxtColor: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            CtmText(
              sampleTxt: 'Rating: ${driver['rating'].toStringAsFixed(1)} ★',
              sampleTxtColor: Colors.yellow,
              fontSize: 16,
            ),
            CtmText(
              sampleTxt: 'Cost: \$${driver['cost'].toStringAsFixed(2)}',
              sampleTxtColor: Colors.white70,
              fontSize: 16,
            ),
            const SizedBox(height: 16),
            CtmButton(
              btnName: 'Select Driver',
              btnColor: Colors.green.withOpacity(0.7),
              onTap: () {
                setState(() => _selectedDriverId = driver['id']);
                Navigator.pop(context);
                _submitJob();
              },
              fontSize: 18,
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const CtmText(
                sampleTxt: 'Cancel',
                sampleTxtColor: Colors.red,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const googleApiKey = 'YOUR_GOOGLE_API_KEY'; // Replace with actual key
    if (googleApiKey == 'YOUR_GOOGLE_API_KEY') {
      debugPrint(
          'WARNING: Replace YOUR_GOOGLE_API_KEY with a valid Google Maps API key');
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const CtmText(
          sampleTxt: 'Book Your Ride',
          sampleTxtColor: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
          alignment: Alignment.center,
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Pickup Location
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.grey[800]!, Colors.grey[600]!],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: GooglePlaceAutoCompleteTextField(
                      textEditingController: _pickupController,
                      googleAPIKey: googleApiKey,
                      inputDecoration: const InputDecoration(
                        hintText: 'Enter Pickup Location',
                        hintStyle:
                            TextStyle(color: Colors.white70, fontSize: 18),
                        prefixIcon:
                            Icon(Icons.location_on, color: Colors.white),
                        border: InputBorder.none,
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                      ),
                      debounceTime: 600,
                      isLatLngRequired: true,
                      getPlaceDetailWithLatLng: (Prediction prediction) {
                        _pickupController.text = prediction.description ?? '';
                        _pickupLatLng = GeoPoint(
                          double.parse(prediction.lat ?? '0'),
                          double.parse(prediction.lng ?? '0'),
                        );
                      },
                      itemClick: (Prediction prediction) {
                        _pickupController.text = prediction.description ?? '';
                        _pickupController.selection =
                            TextSelection.fromPosition(
                          TextPosition(offset: _pickupController.text.length),
                        );
                      },
                      textStyle:
                          const TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Drop-off Location
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.grey[800]!, Colors.grey[600]!],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: GooglePlaceAutoCompleteTextField(
                      textEditingController: _dropoffController,
                      googleAPIKey: googleApiKey,
                      inputDecoration: const InputDecoration(
                        hintText: 'Enter Drop-off Location',
                        hintStyle:
                            TextStyle(color: Colors.white70, fontSize: 18),
                        prefixIcon: Icon(Icons.flag, color: Colors.white),
                        border: InputBorder.none,
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                      ),
                      debounceTime: 600,
                      isLatLngRequired: true,
                      getPlaceDetailWithLatLng: (Prediction prediction) {
                        _dropoffController.text = prediction.description ?? '';
                        _dropoffLatLng = GeoPoint(
                          double.parse(prediction.lat ?? '0'),
                          double.parse(prediction.lng ?? '0'),
                        );
                      },
                      itemClick: (Prediction prediction) {
                        _dropoffController.text = prediction.description ?? '';
                        _dropoffController.selection =
                            TextSelection.fromPosition(
                          TextPosition(offset: _dropoffController.text.length),
                        );
                      },
                      textStyle:
                          const TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  const SizedBox(height: 20),
                  CtmButton(
                    btnName: 'Search Drivers',
                    btnColor: Colors.blue.withOpacity(0.7),
                    onTap: _fetchDrivers,
                    fontSize: 18,
                  ),
                  const SizedBox(height: 30),
                  const CtmText(
                    sampleTxt: 'Available Drivers',
                    sampleTxtColor: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: _isLoading
                        ? const Center(
                            child:
                                CircularProgressIndicator(color: Colors.white))
                        : _drivers.isEmpty
                            ? const Center(
                                child: CtmText(
                                  sampleTxt: 'No drivers available',
                                  sampleTxtColor: Colors.white70,
                                  fontSize: 16,
                                  alignment: Alignment.center,
                                ),
                              )
                            : ListView.builder(
                                itemCount: _drivers.length,
                                itemBuilder: (context, index) {
                                  final driver = _drivers[index];
                                  return AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 8),
                                    decoration: BoxDecoration(
                                      color: Colors.grey[850],
                                      borderRadius: BorderRadius.circular(15),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.3),
                                          blurRadius: 5,
                                          offset: const Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                    child: ListTile(
                                      contentPadding: const EdgeInsets.all(10),
                                      leading: ClipOval(
                                        child: Image.asset(
                                          driver['photo'],
                                          width: 50,
                                          height: 50,
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  const Icon(
                                            Icons.person,
                                            size: 50,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                      title: CtmText(
                                        sampleTxt: driver['name'],
                                        sampleTxtColor: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      subtitle: CtmText(
                                        sampleTxt:
                                            'Rating: ${driver['rating'].toStringAsFixed(1)} ★ | Cost: \$${driver['cost'].toStringAsFixed(2)}',
                                        sampleTxtColor: Colors.white70,
                                        fontSize: 14,
                                      ),
                                      trailing: const Icon(
                                          Icons.arrow_forward_ios,
                                          color: Colors.white70),
                                      onTap: () =>
                                          _showDriverSelectionModal(driver),
                                    ),
                                  );
                                },
                              ),
                  ),
                ],
              ),
            ),
            if (_isLoading)
              Container(
                color: Colors.black54,
                child: const Center(
                    child: CircularProgressIndicator(color: Colors.white)),
              ),
          ],
        ),
      ),
      floatingActionButton: _selectedDriverId != null
          ? FloatingActionButton(
              backgroundColor: Colors.green,
              onPressed: _submitJob,
              child: const Icon(Icons.check, color: Colors.white),
            )
          : null,
    );
  }

  @override
  void dispose() {
    _pickupController.dispose();
    _dropoffController.dispose();
    super.dispose();
  }
}
