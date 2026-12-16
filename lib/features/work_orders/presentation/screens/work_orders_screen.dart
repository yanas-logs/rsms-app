import 'package:flutter/material.dart';

class WorkOrdersScreen extends StatelessWidget {
  const WorkOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Service Ticket List')),
      body: const Center(
        child: Text('There are no active service tickets yet.'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // TODO: Open the "Add Service Ticket" form
        },
        icon: const Icon(Icons.add),
        label: const Text('New Ticket'),
      ),
    );
  }
}
