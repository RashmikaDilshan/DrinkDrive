import 'package:flutter/material.dart';
import 'package:drink_and_drive/widgets/cbtn.dart';
import 'package:drink_and_drive/widgets/ctxt.dart';
import 'package:drink_and_drive/screens/job_page.dart';
import 'package:drink_and_drive/screens/completed_jobs_page.dart';

class DriverDashboard extends StatelessWidget {
  DriverDashboard({super.key}); // Removed 'const' from constructor

  // Mock job data (replace with Firestore stream later)
  final List<Map<String, dynamic>> jobs = [
    {
      'id': '1',
      'pickup': '123 Main St',
      'dropoff': '456 Elm St',
      'payment': 15.0,
    },
    {
      'id': '2',
      'pickup': '789 Oak Ave',
      'dropoff': '101 Pine Rd',
      'payment': 20.0,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const CtmText(
          sampleTxt: 'Driver Dashboard',
          sampleTxtColor: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CompletedJobsPage()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CtmText(
              sampleTxt: 'Available Jobs',
              sampleTxtColor: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: jobs.length,
                itemBuilder: (context, index) {
                  final job = jobs[index];
                  return Card(
                    color: Colors.grey[800],
                    margin: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Padding(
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
                            sampleTxt:
                                'Payment: \$${job['payment'].toStringAsFixed(2)}',
                            sampleTxtColor: Colors.white,
                            fontSize: 16,
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              CtmButton(
                                btnName: 'Accept',
                                btnColor: Colors.green,
                                onTap: () {
                                  // TODO: Update job status in Firestore
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          JobPage(jobId: job['id']),
                                    ),
                                  );
                                },
                                fontSize: 16,
                              ),
                              const SizedBox(width: 10),
                              CtmButton(
                                btnName: 'Reject',
                                btnColor: Colors.red,
                                onTap: () {
                                  // TODO: Remove job from Firestore or mark as rejected
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text('Job rejected')),
                                  );
                                },
                                fontSize: 16,
                              ),
                            ],
                          ),
                        ],
                      ),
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
}
