import 'package:flutter/material.dart';

void main() {
  runApp(const EcoApp());
}

class EcoApp extends StatelessWidget {
  const EcoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Eco Neighbourhood',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F8F2),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF176B45),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF3F8F2),
          elevation: 0,
        ),
      ),
      home: const EcoHome(),
    );
  }
}

class EcoHome extends StatefulWidget {
  const EcoHome({super.key});

  @override
  State<EcoHome> createState() => _EcoHomeState();
}

class _EcoHomeState extends State<EcoHome> {
  int page = 0;
  final List<Map<String, String>> reports = [];

  final location = TextEditingController();
  final description = TextEditingController();

  String category = 'Garbage Overflow';

  @override
  void dispose() {
    location.dispose();
    description.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '🌱 Eco Neighbourhood',
          style: TextStyle(
            color: Color(0xFF176B45),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: IndexedStack(
        index: page,
        children: [
          dashboard(),
          reportPage(),
          trackPage(),
          communityPage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: page,
        onDestinationSelected: (value) {
          setState(() => page = value);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            label: 'Report',
          ),
          NavigationDestination(
            icon: Icon(Icons.track_changes),
            label: 'Track',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups_outlined),
            label: 'Community',
          ),
        ],
      ),
    );
  }

  Widget heading(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Color(0xFF183528),
          ),
        ),
        const SizedBox(height: 7),
        Text(
          subtitle,
          style: const TextStyle(
            color: Colors.black54,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget card(String title, String number, IconData icon,
      Color color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 12),
          Text(
            number,
            style: const TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(title, style: const TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }

  Widget dashboard() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        heading(
          'Welcome Back! 🌿',
          'Together, let us build a cleaner neighbourhood.',
        ),
        const SizedBox(height: 25),

        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFF176B45),
                Color(0xFF4CAF50),
              ],
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.eco, color: Colors.white, size: 40),
              SizedBox(height: 12),
              Text(
                'Make Your Neighbourhood Greener!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Report problems. Take action. Create change.',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),

        const SizedBox(height: 25),
        heading('Our Dashboard', 'Live session statistics'),
        const SizedBox(height: 15),

        Row(
          children: [
            Expanded(
              child: card('Reported', '${reports.length}',
                  Icons.report, Colors.orange),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: card('Pending', '${reports.length}',
                  Icons.pending_actions, Colors.blue),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: card('Resolved', '0',
                  Icons.check_circle, Colors.green),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: card('Activities', '3',
                  Icons.groups, Colors.purple),
            ),
          ],
        ),

        const SizedBox(height: 25),
        heading('Environmental Issues', 'Problems we can solve together'),
        const SizedBox(height: 10),

        for (final item in [
          'Garbage Overflow',
          'Illegal Dumping',
          'Missed Waste Collection',
          'Drain Blockage',
          'Poor Waste Segregation',
        ])
          Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(Icons.eco, color: Colors.green),
              title: Text(item),
            ),
          ),
      ],
    );
  }

  Widget reportPage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        heading('Report an Issue 📝',
            'Help us keep our neighbourhood clean.'),
        const SizedBox(height: 25),

        const Text('Choose Category'),
        const SizedBox(height: 8),

        DropdownButtonFormField<String>(
          value: category,
          decoration: const InputDecoration(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(),
          ),
          items: [
            'Garbage Overflow',
            'Illegal Dumping',
            'Missed Collection',
            'Drain Blockage',
            'Other',
          ].map((value) {
            return DropdownMenuItem(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              setState(() => category = value);
            }
          },
        ),

        const SizedBox(height: 20),
        const Text('Enter Location'),
        const SizedBox(height: 8),

        TextField(
          controller: location,
          decoration: const InputDecoration(
            hintText: 'Example: Block C, Lane 4',
            prefixIcon: Icon(Icons.location_on),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 20),
        const Text('Describe the Problem'),
        const SizedBox(height: 8),

        TextField(
          controller: description,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: 'Write about the problem...',
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 25),

        ElevatedButton.icon(
          onPressed: () {
            if (location.text.trim().isEmpty ||
                description.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Please fill in all fields'),
                ),
              );
              return;
            }

            setState(() {
              reports.add({
                'category': category,
                'location': location.text.trim(),
                'description': description.text.trim(),
                'status': 'Submitted',
              });

              location.clear();
              description.clear();
              page = 2;
            });
          },
          icon: const Icon(Icons.send),
          label: const Text('Submit Report'),
        ),
      ],
    );
  }

  Widget trackPage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        heading('Track Issues 📍',
            'Check the progress of reported problems.'),

        const SizedBox(height: 20),

        if (reports.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(30),
              child: Text('No reports submitted yet.'),
            ),
          ),

        for (int i = 0; i < reports.length; i++)
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    reports[i]['category']!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('Location: ${reports[i]['location']}'),
                  Text('Problem: ${reports[i]['description']}'),
                  const SizedBox(height: 12),
                  Text(
                    'Status: ${reports[i]['status']}',
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (reports[i]['status'] != 'Resolved')
                    TextButton(
                      onPressed: () {
                        setState(() {
                          const statuses = [
                            'Submitted',
                            'Under Review',
                            'In Progress',
                            'Resolved',
                          ];
                          int current = statuses.indexOf(
                              reports[i]['status']!);
                          reports[i]['status'] =
                              statuses[current + 1];
                        });
                      },
                      child: const Text('Update Status'),
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget communityPage() {
  final ngos = [
    {
      'name': 'Prijiva',
      'work': 'Community awareness and environmental activities',
    },
    {
      'name': 'Sukuki Exnora',
      'work': 'Waste management and cleanliness initiatives',
    },
    {
      'name': 'Prakriti Environment Society',
      'work': 'Environmental protection and plantation activities',
    },
    {
      'name': 'Dha3R NGO',
      'work': 'Reduce, reuse and recycle awareness',
    },
    {
      'name': 'VISVA Sustainable Foundation',
      'work': 'Sustainability and environmental awareness',
    },
  ];

  final activities = [
    'Tree Plantation',
    'Cleanliness Drives',
    'Waste Awareness',
    'Plastic-Free Campaigns',
    'Waste Segregation Awareness',
  ];

  return ListView(
    padding: const EdgeInsets.all(16),
    children: [
      heading(
        'Environmental NGOs',
        'Connect with environmental organisations.',
      ),
      const SizedBox(height: 15),

      ...ngos.map(
        (ngo) => card(
          ngo['name']!,
          ngo['work']!,
          Icons.volunteer_activism,
          Colors.green,
        ),
      ),

      const SizedBox(height: 25),

      heading(
        'Community Activities',
        'Participate and make your neighbourhood cleaner.',
      ),
      const SizedBox(height: 15),

      ...activities.map(
        (activity) => card(
          activity,
          'Join this community activity.',
          Icons.eco,
          Colors.green,
        ),
      ),
    ],
  );
}
}