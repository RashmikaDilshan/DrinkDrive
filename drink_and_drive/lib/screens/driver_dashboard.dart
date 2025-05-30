import 'package:flutter/material.dart';
import 'package:drink_and_drive/widgets/cbtn.dart';
import 'package:drink_and_drive/widgets/ctxt.dart';
import 'package:drink_and_drive/screens/job_page.dart';
import 'package:drink_and_drive/screens/completed_jobs_page.dart';

class DriverDashboard extends StatefulWidget {
  const DriverDashboard({super.key});

  @override
  DriverDashboardState createState() => DriverDashboardState();
}

class DriverDashboardState extends State<DriverDashboard>
    with SingleTickerProviderStateMixin {
  final List<Map<String, dynamic>> jobs = [
    {
      'id': '1',
      'pickup': '123 Main St',
      'dropoff': '456 Elm St',
      'payment': 15.0,
      'urgency': 'normal',
    },
    {
      'id': '2',
      'pickup': '789 Oak Ave',
      'dropoff': '101 Pine Rd',
      'payment': 20.0,
      'urgency': 'high',
    },
  ];

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _refreshJobs() async {
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Job list refreshed')),
      );
    }
  }

  Future<bool> _confirmReject(BuildContext context) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            insetPadding:
                EdgeInsets.only(left: 30, right: 30, top: 250, bottom: 250),
            backgroundColor: Colors.grey[900],
            title: const CtmText(
              sampleTxt: 'Reject Job',
              sampleTxtColor: Color.fromARGB(255, 172, 21, 21),
              fontSize: 40,
              backgroungColor: Colors.transparent,
              fontWeight: FontWeight.bold,
              alignment: Alignment.center,
            ),
            content: const CtmText(
              sampleTxt: 'Are you sure,you want to reject this job?',
              sampleTxtColor: Colors.white,
              backgroungColor: Colors.transparent,
              alignment: Alignment.center,
              fontSize: 25,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const CtmText(
                  sampleTxt: 'Cancel',
                  sampleTxtColor: Color.fromARGB(255, 49, 173, 82),
                  fontSize: 30,
                  alignment: Alignment.center,
                  backgroungColor: Colors.transparent,
                ),
              ),
              SizedBox(height: 20),
              CtmButton(
                btnName: 'Reject',
                btnColor: Colors.red,
                onTap: () => Navigator.pop(context, true),
                fontSize: 16,
              ),
            ],
          ),
        ) ??
        false;
  }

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
          alignment: Alignment.center,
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
            tooltip: 'View Completed Jobs',
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: RefreshIndicator(
          onRefresh: _refreshJobs,
          color: Colors.white,
          backgroundColor: Colors.grey[800],
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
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
                      return AnimatedBuilder(
                        animation: _controller,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(0, 50 * (1 - _fadeAnimation.value)),
                            child: Opacity(
                              opacity: _fadeAnimation.value,
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          JobPage(jobId: job['id']),
                                    ),
                                  );
                                },
                                child: Card(
                                  color: Colors.grey[800],
                                  elevation: 4,
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 8.0),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.location_on,
                                              color: job['urgency'] == 'high'
                                                  ? Colors.red
                                                  : Colors.white,
                                              size: 20,
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: CtmText(
                                                sampleTxt:
                                                    'Pickup: ${job['pickup']}',
                                                sampleTxtColor: Colors.white,
                                                fontSize: 20,
                                                backgroungColor:
                                                    Colors.transparent,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.flag,
                                              color: job['urgency'] == 'high'
                                                  ? Colors.red
                                                  : Colors.white,
                                              size: 20,
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: CtmText(
                                                sampleTxt:
                                                    'Drop-off: ${job['dropoff']}',
                                                sampleTxtColor: Colors.white,
                                                fontSize: 20,
                                                backgroungColor:
                                                    Colors.transparent,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.attach_money,
                                              color: Colors.green,
                                              size: 20,
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: CtmText(
                                                sampleTxt:
                                                    'Payment: \$${job['payment'].toStringAsFixed(2)}',
                                                sampleTxtColor: Colors.white,
                                                fontSize: 20,
                                                backgroungColor:
                                                    Colors.transparent,
                                              ),
                                            ),
                                          ],
                                        ),
                                        if (job['urgency'] == 'high') ...[
                                          const SizedBox(height: 8),
                                          CtmText(
                                            backgroungColor: Colors.transparent,
                                            sampleTxt: 'High Priority',
                                            sampleTxtColor: Colors.red,
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ],
                                        const SizedBox(height: 12),
                                        // Use Wrap instead of Row to handle overflow
                                        Wrap(
                                          spacing: 10,
                                          runSpacing: 10,
                                          alignment: WrapAlignment.end,
                                          children: [
                                            _buildAnimatedButton(
                                              btnName: 'Accept',
                                              btnColor: Colors.green,
                                              onTap: () async {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                        'Accepting job ${job['id']}...'),
                                                    duration: const Duration(
                                                        seconds: 1),
                                                  ),
                                                );
                                                await Future.delayed(
                                                    const Duration(seconds: 1));
                                                if (mounted) {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          JobPage(
                                                              jobId: job['id']),
                                                    ),
                                                  );
                                                }
                                              },
                                            ),
                                            _buildAnimatedButton(
                                              btnName: 'Reject',
                                              btnColor: Colors.red,
                                              onTap: () async {
                                                final confirm =
                                                    await _confirmReject(
                                                        context);
                                                if (confirm && mounted) {
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    SnackBar(
                                                        content: Text(
                                                            'Job ${job['id']} rejected')),
                                                  );
                                                }
                                              },
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedButton({
    required String btnName,
    required Color btnColor,
    required VoidCallback onTap,
  }) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: 1.0 + (_fadeAnimation.value * 0.005),
          child: CtmButton(
            btnName: btnName,
            btnColor: btnColor.withOpacity(0.8),
            onTap: onTap,
            fontSize: 16,
          ),
        );
      },
    );
  }
}
