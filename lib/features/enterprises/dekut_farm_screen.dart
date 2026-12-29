import 'package:flutter/material.dart';

class DekutFarmScreen extends StatefulWidget {
  const DekutFarmScreen({super.key});

  @override
  State<DekutFarmScreen> createState() => _DekutFarmScreenState();
}

class _FarmJob {
  const _FarmJob({
    required this.id,
    required this.title,
    required this.category,
    required this.workDate,
    required this.slotsAvailable,
    required this.payDetails,
    required this.status,
    required this.details,
  });

  final String id;
  final String title;
  final String category;
  final String workDate;
  final int slotsAvailable;
  final String payDetails;
  final String status;
  final String details;
}

class _FarmProduct {
  const _FarmProduct({
    required this.id,
    required this.title,
    required this.pricePerUnit,
    required this.availableQty,
    required this.unit,
    required this.icon,
  });

  final String id;
  final String title;
  final int pricePerUnit;
  final int availableQty;
  final String unit;
  final IconData icon;
}

class _DekutFarmScreenState extends State<DekutFarmScreen> {
  String _selectedTab = 'Work'; // 'Work' | 'Shop'

  static const List<_FarmJob> _jobs = [
    _FarmJob(
      id: 'coffee_block_b',
      title: 'Coffee Farming & Picking',
      category: 'Coffee',
      workDate: 'Seasonal • Block B',
      slotsAvailable: 20,
      payDetails: 'Per kg / daily rate',
      status: 'Open',
      details: 'Coffee picking, weeding, and general farm upkeep.',
    ),
    _FarmJob(
      id: 'maize_harvest',
      title: 'Maize Harvesting Crew',
      category: 'Maize',
      workDate: 'Upcoming Harvest Window',
      slotsAvailable: 30,
      payDetails: 'Daily rate',
      status: 'Open',
      details: 'Harvesting, sorting, and bagging dry maize at the university farm.',
    ),
  ];

  static const List<_FarmProduct> _farmProducts = [
    _FarmProduct(
      id: 'farm_coffee_250g',
      title: 'Farm-Grown Coffee (250g)',
      pricePerUnit: 320,
      availableQty: 40,
      unit: 'pack',
      icon: Icons.coffee,
    ),
    _FarmProduct(
      id: 'dry_maize_2kg',
      title: 'Dry Maize (2kg)',
      pricePerUnit: 150,
      availableQty: 60,
      unit: 'pack',
      icon: Icons.grass,
    ),
  ];

  void _openInquirySheet({String? jobTitle}) {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final messageCtrl = TextEditingController(
      text: jobTitle != null ? 'Interested in: $jobTitle' : '',
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          20,
          20,
          MediaQuery.of(context).viewInsets.bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              jobTitle != null ? 'Apply / Inquire: $jobTitle' : 'Farm Inquiry',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Phone Number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: messageCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Message / Availability',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Farm inquiry submitted!')),
                  );
                },
                child: const Text('Submit Inquiry'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openPurchaseSheet(_FarmProduct item) {
    int qty = 1;
    final int maxQty = item.availableQty;
    final int price = item.pricePerUnit;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) {
          final int total = qty * price;
          return Padding(
            padding: EdgeInsets.fromLTRB(
              20,
              20,
              20,
              MediaQuery.of(context).viewInsets.bottom + 20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Buy ${item.title}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text('Price: KSh $price per ${item.unit} • Available: $maxQty'),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Text('Quantity:', style: TextStyle(fontWeight: FontWeight.w600)),
                    const Spacer(),
                    IconButton(
                      onPressed: qty > 1 ? () => setModalState(() => qty--) : null,
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Text('$qty', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    IconButton(
                      onPressed: qty < maxQty ? () => setModalState(() => qty++) : null,
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total to Pay:', style: TextStyle(fontSize: 16)),
                    Text(
                      'KSh $total',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF006432),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Order placed: $qty x ${item.title} (KSh $total)'),
                        ),
                      );
                    },
                    child: const Text('Confirm Purchase'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('Farm Work'),
                  selected: _selectedTab == 'Work',
                  onSelected: (_) => setState(() => _selectedTab = 'Work'),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Farm Products'),
                  selected: _selectedTab == 'Shop',
                  onSelected: (_) => setState(() => _selectedTab = 'Shop'),
                ),
              ],
            ),
          ),
          Expanded(
            child: _selectedTab == 'Work'
                ? ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _jobs.length,
                    itemBuilder: (context, index) {
                      final job = _jobs[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      job.title,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Chip(
                                    label: Text(job.status),
                                    backgroundColor: Colors.green.withValues(alpha: 0.15),
                                    labelStyle: TextStyle(
                                      color: Colors.green[800],
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '${job.workDate} • ${job.slotsAvailable} slots • ${job.payDetails}',
                                style: TextStyle(color: Colors.grey[700], fontSize: 13),
                              ),
                              const SizedBox(height: 8),
                              Text(job.details),
                              const SizedBox(height: 12),
                              Align(
                                alignment: Alignment.centerRight,
                                child: ElevatedButton.icon(
                                  onPressed: () => _openInquirySheet(jobTitle: job.title),
                                  icon: const Icon(Icons.assignment_turned_in),
                                  label: const Text('Inquire / Apply'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _farmProducts.length,
                    itemBuilder: (context, index) {
                      final item = _farmProducts[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: const Color(0xFF006432).withValues(alpha: 0.12),
                            child: Icon(item.icon, color: const Color(0xFF006432)),
                          ),
                          title: Text(
                            item.title,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            'KSh ${item.pricePerUnit}/${item.unit} • ${item.availableQty} available',
                          ),
                          trailing: ElevatedButton(
                            onPressed: () => _openPurchaseSheet(item),
                            child: const Text('Buy'),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openInquirySheet(),
        icon: const Icon(Icons.mail_outline),
        label: const Text('Farm Inquiry'),
      ),
    );
  }
}