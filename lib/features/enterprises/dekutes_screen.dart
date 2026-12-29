import 'package:flutter/material.dart';

class DekutesScreen extends StatefulWidget {
  const DekutesScreen({super.key});

  @override
  State<DekutesScreen> createState() => _DekutesScreenState();
}

class _DekutesItem {
  const _DekutesItem({
    required this.id,
    required this.title,
    required this.type,
    required this.pricePerUnit,
    required this.availableQty,
    required this.whenAvailable,
    required this.icon,
  });

  final String id;
  final String title;
  final String type;
  final int pricePerUnit;
  final int availableQty;
  final String whenAvailable;
  final IconData icon;
}

class _DekutesScreenState extends State<DekutesScreen> {
  String _selectedFilter = 'All';

  static const List<_DekutesItem> _items = [
    _DekutesItem(
      id: 'yoghurt_500ml',
      title: 'DeKUT Fresh Yoghurt (500ml)',
      type: 'Products',
      pricePerUnit: 80,
      availableQty: 45,
      whenAvailable: 'Available today',
      icon: Icons.local_drink,
    ),
    _DekutesItem(
      id: 'dekut_coffee_250g',
      title: 'DeKUT Coffee (250g)',
      type: 'Products',
      pricePerUnit: 350,
      availableQty: 30,
      whenAvailable: 'Available today',
      icon: Icons.coffee,
    ),
    _DekutesItem(
      id: 'detergent_1l',
      title: 'Multipurpose Detergent (1L)',
      type: 'Products',
      pricePerUnit: 180,
      availableQty: 25,
      whenAvailable: 'Available today',
      icon: Icons.cleaning_services,
    ),
    _DekutesItem(
      id: 'tent_100',
      title: '100-Seater Event Tent',
      type: 'Rentals',
      pricePerUnit: 5000,
      availableQty: 4,
      whenAvailable: 'Available from tomorrow',
      icon: Icons.holiday_village,
    ),
    _DekutesItem(
      id: 'plastic_chairs',
      title: 'Plastic Chairs',
      type: 'Rentals',
      pricePerUnit: 20,
      availableQty: 150,
      whenAvailable: 'Available today',
      icon: Icons.chair,
    ),
  ];

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _openPurchaseSheet(_DekutesItem item) {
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
                Text('Price: KSh $price each • In stock: $maxQty'),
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

  void _openBookingSheet(_DekutesItem item) {
    int qty = 1;
    int days = 1;
    DateTime pickupDate = DateTime.now().add(const Duration(days: 1));
    final int maxQty = item.availableQty;
    final int pricePerDay = item.pricePerUnit;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) {
          final DateTime returnDate = pickupDate.add(Duration(days: days));
          final int amountToPay = qty * pricePerDay * days;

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
                  'Book ${item.title}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text('Available now: $maxQty units'),
                Text('When available: ${item.whenAvailable}'),
                Text('Rate: KSh $pricePerDay per unit / day'),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text('Units:', style: TextStyle(fontWeight: FontWeight.w600)),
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
                Row(
                  children: [
                    const Text('Days:', style: TextStyle(fontWeight: FontWeight.w600)),
                    const Spacer(),
                    IconButton(
                      onPressed: days > 1 ? () => setModalState(() => days--) : null,
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Text('$days', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    IconButton(
                      onPressed: () => setModalState(() => days++),
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Pickup: ${_formatDate(pickupDate)}'),
                    TextButton(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: pickupDate,
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(const Duration(days: 365)),
                        );
                        if (picked != null) {
                          setModalState(() => pickupDate = picked);
                        }
                      },
                      child: const Text('Change Date'),
                    ),
                  ],
                ),
                Text(
                  'Return by: ${_formatDate(returnDate)}',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Amount to Pay:', style: TextStyle(fontSize: 16)),
                    Text(
                      'KSh $amountToPay',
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
                          content: Text(
                            'Booked $qty ${item.title} • Return ${_formatDate(returnDate)} • KSh $amountToPay',
                          ),
                        ),
                      );
                    },
                    child: const Text('Confirm Booking'),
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
    final filtered = _selectedFilter == 'All'
        ? _items
        : _items.where((i) => i.type == _selectedFilter).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Row(
            children: ['All', 'Products', 'Rentals'].map((label) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(label),
                  selected: _selectedFilter == label,
                  onSelected: (_) => setState(() => _selectedFilter = label),
                ),
              );
            }).toList(),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final item = filtered[index];
              final bool isRental = item.type == 'Rentals';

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
                    'KSh ${item.pricePerUnit}${isRental ? '/day' : ''} • ${item.availableQty} available\n${item.whenAvailable}',
                  ),
                  isThreeLine: true,
                  trailing: ElevatedButton(
                    onPressed: () =>
                        isRental ? _openBookingSheet(item) : _openPurchaseSheet(item),
                    child: Text(isRental ? 'Book' : 'Buy'),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}