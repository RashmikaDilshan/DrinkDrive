import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geolocator/geolocator.dart';

class JobService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Create a new job
  Future<void> createJob({
    required String passengerId,
    required Map<String, double> pickupLocation,
    required Map<String, double> dropoffLocation,
    required double paymentAmount,
  }) async {
    try {
      await _firestore.collection('jobs').add({
        'passengerId': passengerId,
        'driverId': null,
        'pickupLocation': pickupLocation,
        'dropoffLocation': dropoffLocation,
        'status': 'pending',
        'paymentAmount': paymentAmount,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to create job: $e');
    }
  }

  // Get real-time job notifications for drivers
  Stream<QuerySnapshot> getNearbyJobs() {
    return _firestore
        .collection('jobs')
        .where('status', isEqualTo: 'pending')
        .snapshots();
  }

  // Accept a job
  Future<void> acceptJob(String jobId, String driverId) async {
    try {
      await _firestore.collection('jobs').doc(jobId).update({
        'driverId': driverId,
        'status': 'accepted',
      });
    } catch (e) {
      throw Exception('Failed to accept job: $e');
    }
  }

  // Reject a job (delete from driver's view)
  Future<void> rejectJob(String jobId) async {
    try {
      await _firestore.collection('jobs').doc(jobId).delete();
    } catch (e) {
      throw Exception('Failed to reject job: $e');
    }
  }

  // Complete a job
  Future<void> completeJob({
    required String jobId,
    required String driverId,
    required String passengerId,
    required Map<String, double> pickupLocation,
    required Map<String, double> dropoffLocation,
    required double paymentAmount,
    required double rating,
    required String comment,
  }) async {
    try {
      await _firestore.collection('completed_jobs').doc(jobId).set({
        'driverId': driverId,
        'passengerId': passengerId,
        'pickupLocation': pickupLocation,
        'dropoffLocation': dropoffLocation,
        'paymentAmount': paymentAmount,
        'rating': rating,
        'comment': comment,
        'completedAt': FieldValue.serverTimestamp(),
      });
      await _firestore.collection('jobs').doc(jobId).delete();
    } catch (e) {
      throw Exception('Failed to complete job: $e');
    }
  }

  // Get completed jobs for a driver
  Stream<QuerySnapshot> getCompletedJobs(String driverId) {
    return _firestore
        .collection('completed_jobs')
        .where('driverId', isEqualTo: driverId)
        .snapshots();
  }
}
