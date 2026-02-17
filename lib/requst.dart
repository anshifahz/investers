import 'package:flutter/material.dart';

class viewre extends StatelessWidget {
  const viewre({Key? key}) : super(key: key);

  static final List<Map<String, String>> _requests = [
    {'title': 'Investment Withdrawal', 'date': '12 Aug 2024', 'status': 'Pending'},
    {'title': 'Profile Update Request', 'date': '08 Aug 2024', 'status': 'Approved'},
    {'title': 'Change Bank Details', 'date': '01 Aug 2024', 'status': 'Rejected'},
  ];

  Color _statusColor(String status) {
    switch (status) {
      case 'Approved':
        return Colors.green;
      case 'Rejected':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _requests.length,
      itemBuilder: (context, index) {
        final request = _requests[index];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: const Icon(Icons.request_page, color: Colors.blue),
            title: Text(request['title']!),
            subtitle: Text('Date: ${request['date']}'),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _statusColor(request['status']!).withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                request['status']!,
                style: TextStyle(
                  color: _statusColor(request['status']!),
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
            onTap: () {
              _showRequestDetails(context, request);
            },
          ),
        );
      },
    );
  }

  void _showRequestDetails(BuildContext context, Map<String, String> request) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                request['title']!,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text('Date: ${request['date']}'),
              const SizedBox(height: 6),
              Text('Status: ${request['status']}'),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
