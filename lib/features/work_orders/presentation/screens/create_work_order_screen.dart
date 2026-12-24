import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/work_order_provider.dart';

// Screen containing the form to create a new repair work order ticket.
class CreateWorkOrderScreen extends StatefulWidget {
  const CreateWorkOrderScreen({super.key});

  @override
  State<CreateWorkOrderScreen> createState() => _CreateWorkOrderScreenState();
}

class _CreateWorkOrderScreenState extends State<CreateWorkOrderScreen> {
  final _formKey = GlobalKey<FormState>();

  final _customerNameController = TextEditingController();
  final _customerPhoneController = TextEditingController();
  final _itemNameController = TextEditingController();
  final _itemIdentifierController = TextEditingController();
  final _accessoriesController = TextEditingController();
  final _issueDescriptionController = TextEditingController();
  final _estimatedCostController = TextEditingController();

  @override
  void dispose() {
    _customerNameController.dispose();
    _customerPhoneController.dispose();
    _itemNameController.dispose();
    _itemIdentifierController.dispose();
    _accessoriesController.dispose();
    _issueDescriptionController.dispose();
    _estimatedCostController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    final estimatedCost =
    double.tryParse(_estimatedCostController.text.trim()) ?? 0.0;

    await context.read<WorkOrderProvider>().addWorkOrder(
      customerName: _customerNameController.text,
      customerPhone: _customerPhoneController.text,
      itemName: _itemNameController.text,
      itemIdentifier: _itemIdentifierController.text,
      includedAccessories: _accessoriesController.text,
      issueDescription: _issueDescriptionController.text,
      estimatedCost: estimatedCost,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Work order ticket created successfully.'),
      ),
    );

    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Work Order'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildSectionHeader(context, 'Customer Information'),
            const SizedBox(height: 12),
            TextFormField(
              controller: _customerNameController,
              decoration: const InputDecoration(
                labelText: 'Customer Name *',
                hintText: 'Enter full name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person_outline),
              ),
              textInputAction: TextInputAction.next,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Customer name is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _customerPhoneController,
              decoration: const InputDecoration(
                labelText: 'Phone Number *',
                hintText: 'e.g., +628123456789',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone_outlined),
              ),
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Phone number is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            _buildSectionHeader(context, 'Device & Issue Details'),
            const SizedBox(height: 12),
            TextFormField(
              controller: _itemNameController,
              decoration: const InputDecoration(
                labelText: 'Device / Item Name *',
                hintText: 'e.g., Device A Type 1, Device B Type 2',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.devices_other_outlined),
              ),
              textInputAction: TextInputAction.next,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Device or item name is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _itemIdentifierController,
              decoration: const InputDecoration(
                labelText: 'Serial Number / IMEI / Plate (Optional)',
                hintText: 'Unique unit identifier',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.qr_code_outlined),
              ),
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _accessoriesController,
              decoration: const InputDecoration(
                labelText: 'Included Accessories (Optional)',
                hintText: 'e.g., Accessories A, Accessories B, Accessories C',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.inventory_2_outlined),
              ),
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _issueDescriptionController,
              decoration: const InputDecoration(
                labelText: 'Reported Issue *',
                hintText: 'Describe the problem or requested service',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
              maxLines: 3,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Issue description is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _estimatedCostController,
              decoration: const InputDecoration(
                labelText: 'Estimated Cost in IDR (Optional)',
                hintText: 'e.g., 150000',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.payments_outlined),
              ),
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _submitForm,
              icon: const Icon(Icons.check),
              label: const Text('Create Work Order Ticket'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
