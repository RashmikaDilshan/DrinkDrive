import 'package:flutter/material.dart';
import 'package:drink_and_drive/widgets/ctxt.dart';

class CompletedJobsPage extends StatelessWidget {
  CompletedJobsPage({super.key}); // Removed 'const' from constructor

  // Mock completed jobs data (replace with Firestore fetch)
  final List<Map<String, dynamic>> completedJobs = [
    {
      'id': '1',
      'date': '2025-05-28',
      'pickup': '123 Main St',
      'dropoff': '456 Elm St',
      'payment': 15.0,
      'rating': 4.5,
    },
    {
      'id': '2',
      'date': '2025-05-27',
      'pickup': '789 Oak Ave',
      'dropoff': '101 Pine Rd',
      'payment': 20.0,
      'rating': 5.0,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const CtmText(
          sampleTxt: 'Completed Jobs',
          sampleTxtColor: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: completedJobs.length,
          itemBuilder: (context, index) {
            final job = completedJobs[index];
            return Card(
              color: Colors.grey[800],
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CtmText(
                      sampleTxt: 'Date: ${job['date']}',
                      sampleTxtColor: Colors.white,
                      fontSize: 16,
                    ),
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
                      sampleTxt:
                          'Payment: \$${job['payment'].toStringAsFixed(2)}',
                      sampleTxtColor: Colors.white,
                      fontSize: 16,
                    ),
                    CtmText(
                      sampleTxt: 'Rating: ${job['rating'].toStringAsFixed(1)}',
                      sampleTxtColor: Colors.white,
                      fontSize: 16,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
