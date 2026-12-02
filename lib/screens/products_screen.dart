
import 'add_provision_screen.dart';
import 'package:flutter/material.dart';

const navy = Color(0xFF142B4A);
const background = Color(0xFFF5F7FA);

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final TextEditingController searchController =
      TextEditingController();

  String selectedCategory = 'All';

  // Sample provisions data
  final List<Map<String, dynamic>> provisions = [
    {
      'name': 'Rice',
      'category': 'Food',
      'quantity': 30,
      'unit': 'bags',
      'expiry': '15 Dec 2026',
      'status': 'In Stock',
    },
    {
      'name': 'Cooking Oil',
      'category': 'Food',
      'quantity': 8,
      'unit': 'bottles',
      'expiry': '20 Dec 2026',
      'status': 'Low Stock',
    },
    {
      'name': 'Milk',
      'category': 'Dairy',
      'quantity': 24,
      'unit': 'cartons',
      'expiry': '08 Dec 2026',
      'status': 'Expiring Soon',
    },
    {
      'name': 'Beans',
      'category': 'Food',
      'quantity': 40,
      'unit': 'bags',
      'expiry': '20 Mar 2027',
      'status': 'In Stock',
    },
    {
      'name': 'Bathing Soap',
      'category': 'Hygiene',
      'quantity': 15,
      'unit': 'packs',
      'expiry': 'No expiry date',
      'status': 'In Stock',
    },
  ];

  final List<String> categories = [
    'All',
    'Food',
    'Dairy',
    'Hygiene',
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Search and category filtering
    final filteredProvisions = provisions.where((provision) {
      final matchesSearch = provision['name']
          .toString()
          .toLowerCase()
          .contains(searchController.text.toLowerCase());

      final matchesCategory = selectedCategory == 'All' ||
          provision['category'] == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: const Text(
          'Smart Inventory',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              'Provisions',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Manage your food and essential supplies.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            // Search field
            TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search provisions...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Category filters
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: categories.map((category) {
                  final isSelected =
                      selectedCategory == category;

                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(category),
                      selected: isSelected,
                      selectedColor: navy,
                      labelStyle: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : navy,
                      ),
                      onSelected: (_) {
                        setState(() {
                          selectedCategory = category;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 15),

            // List heading
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'All Provisions',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),
                Text('${filteredProvisions.length} items'),
              ],
            ),

            const SizedBox(height: 12),

            // Provisions list
            Expanded(
              child: filteredProvisions.isEmpty
                  ? const Center(
                      child: Text('No provisions found.'),
                    )
                  : ListView.builder(
                      itemCount: filteredProvisions.length,

                      itemBuilder: (context, index) {
                        final provision =
                            filteredProvisions[index];

                        final status = provision['status'];

                        final statusColor =
                            status == 'In Stock'
                                ? Colors.green
                                : status == 'Low Stock'
                                    ? Colors.orange
                                    : Colors.red;

                        return Card(
                          color: Colors.white,
                          elevation: 0,
                          margin: const EdgeInsets.only(
                            bottom: 12,
                          ),

                          child: Padding(
                            padding: const EdgeInsets.all(14),

                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,

                              children: [
                                Row(
                                  children: [
                                    const CircleAvatar(
                                      backgroundColor:
                                          Color(0xFFEAF0F7),
                                      child: Icon(
                                        Icons.inventory_2_outlined,
                                        color: navy,
                                      ),
                                    ),

                                    const SizedBox(width: 12),

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            provision['name'],
                                            style: const TextStyle(
                                              fontWeight:
                                                  FontWeight.bold,
                                              fontSize: 16,
                                              color: navy,
                                            ),
                                          ),
                                          Text(
                                            provision['category'],
                                            style: const TextStyle(
                                              color: Colors.grey,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    Container(
                                      padding:
                                          const EdgeInsets.symmetric(
                                        horizontal: 9,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: statusColor.withValues(
                                          alpha: 0.12,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        status,
                                        style: TextStyle(
                                          color: statusColor,
                                          fontSize: 11,
                                          fontWeight:
                                              FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const Divider(height: 25),

                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'Available quantity',
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 11,
                                          ),
                                        ),
                                        Text(
                                          '${provision['quantity']} '
                                          '${provision['unit']}',
                                          style: const TextStyle(
                                            fontWeight:
                                                FontWeight.bold,
                                            color: navy,
                                          ),
                                        ),
                                      ],
                                    ),

                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        const Text(
                                          'Expiry date',
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 11,
                                          ),
                                        ),
                                        Text(
                                          provision['expiry'],
                                          style: const TextStyle(
                                            fontWeight:
                                                FontWeight.bold,
                                            color: navy,
                                          ),
                                        ),
                                      ],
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

      // Add provision button
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: navy,
        foregroundColor: Colors.white,
       onPressed: () async {
  final newProvision =
      await Navigator.push<Map<String, dynamic>>(
    context,
    MaterialPageRoute(
      builder: (context) => const AddProvisionScreen(),
    ),
  );

  if (newProvision != null) {
    setState(() {
      final quantity = newProvision['quantity'] as int;
      final reorderLevel =
          newProvision['reorderLevel'] as int;

      newProvision['status'] =
          quantity <= reorderLevel ? 'Low Stock' : 'In Stock';

      provisions.add(newProvision);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Provision added successfully!'),
      ),
    );
  }
},
        icon: const Icon(Icons.add),
        label: const Text('Add Provision'),
      ),
    );
  }
}
