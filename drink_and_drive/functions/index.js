/**
 * Import function triggers from their respective submodules:
 *
 * const {onCall} = require("firebase-functions/v2/https");
 * const {onDocumentWritten} = require("firebase-functions/v2/firestore");
 *
 * See a full list of supported triggers at https://firebase.google.com/docs/functions
 */



// Create and deploy your first functions
// https://firebase.google.com/docs/functions/get-started

// exports.helloWorld = onRequest((request, response) => {
//   logger.info("Hello logs!", {structuredData: true});
//   response.send("Hello from Firebase!");
// });
const functions = require('firebase-functions');
const admin = require('firebase-admin');

admin.initializeApp();

exports.sendJobNotification = functions.firestore
  .document('jobs/{jobId}')
  .onCreate(async (snap, context) => {
    try {
      const jobData = snap.data();
      const passengerId = jobData.passengerId;
      const pickupLocation = jobData.pickupLocation;
      const paymentAmount = (jobData.paymentAmount / 100).toFixed(2);

      // Get all drivers' FCM tokens
      const driversSnapshot = await admin.firestore()
        .collection('users')
        .where('role', '==', 'driver')
        .get();

      if (driversSnapshot.empty) {
        console.log('No drivers found.');
        return null;
      }

      const tokens = [];
      driversSnapshot.forEach(doc => {
        const fcmToken = doc.data().fcmToken;
        if (fcmToken) tokens.push(fcmToken);
      });

      if (tokens.length === 0) {
        console.log('No valid FCM tokens found.');
        return null;
      }

      // Prepare notification payload
      const payload = {
        notification: {
          title: 'New Ride Request',
          body: `Pickup at (${pickupLocation.lat}, ${pickupLocation.lng}) for $${paymentAmount}`,
        },
        data: {
          jobId: context.params.jobId,
          passengerId: passengerId,
          pickupLat: pickupLocation.lat.toString(),
          pickupLng: pickupLocation.lng.toString(),
        },
      };

      // Send notification to all drivers
      const response = await admin.messaging().sendMulticast({
        tokens: tokens,
        notification: payload.notification,
        data: payload.data,
      });

      console.log('Successfully sent notifications:', response.successCount);
      console.log('Failed notifications:', response.failureCount);
      return null;
    } catch (error) {
      console.error('Error sending notification:', error);
      return null;
    }
  });
