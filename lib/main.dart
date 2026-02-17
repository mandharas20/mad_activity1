import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 4, // ✅ now 4 tabs
        child: TabsNonScrollableDemo(),
      ),
    );
  }
}

class TabsNonScrollableDemo extends StatefulWidget {
  const TabsNonScrollableDemo({super.key});

  @override
  State<TabsNonScrollableDemo> createState() => _TabsNonScrollableDemoState();
}

class _TabsNonScrollableDemoState extends State<TabsNonScrollableDemo>
    with SingleTickerProviderStateMixin, RestorationMixin {
  late TabController _tabController;
  final RestorableInt tabIndex = RestorableInt(0);

  // ✅ Controllers for text inputs (Tab 2)
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();

  @override
  String get restorationId => 'tab_non_scrollable_demo';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(tabIndex, 'tab_index');
    _tabController.index = tabIndex.value;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      initialIndex: 0,
      length: 4, // ✅ now 4 tabs
      vsync: this,
    );

    _tabController.addListener(() {
      setState(() {
        tabIndex.value = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    tabIndex.dispose();
    nameCtrl.dispose();
    emailCtrl.dispose();
    super.dispose();
  }

  // ================= TAB 1 =================
  Widget _tab1(BuildContext context) {
    return Container(
      color: Colors.lightBlue.shade50, // ✅ different page color
      padding: const EdgeInsets.all(16),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Welcome to Tab 1!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'This tab shows a Text widget + Alert Dialog.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Alert Dialog'),
                    content: const Text(
                      'Hello! This is an alert dialog from Tab 1.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                );
              },
              child: const Text('Show Alert Dialog'),
            ),
          ],
        ),
      ),
    );
  }

  // ================= TAB 2 =================
  Widget _tab2(BuildContext context) {
    return Container(
      color: Colors.green.shade50, // ✅ different page color
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          const Text(
            'Tab 2: Image + Text Inputs',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                // ✅ Use any working image URL
                'https://picsum.photos/300/200',
                width: 300,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 18),
          TextField(
            controller: nameCtrl,
            decoration: const InputDecoration(
              labelText: 'Name',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: emailCtrl,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.email),
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton(
            onPressed: () {
              FocusScope.of(context).unfocus();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Saved: ${nameCtrl.text.isEmpty ? "No name" : nameCtrl.text}',
                  ),
                ),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  // ================= TAB 3 =================
  Widget _tab3(BuildContext context, String tabName) {
    return Container(
      color: Colors.orange.shade50, // ✅ different page color
      child: Center(
        child: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Button pressed in $tabName tab!'),
              ),
            );
          },
          child: const Text('Click me'),
        ),
      ),
    );
  }

  // ================= TAB 4 =================
  Widget _tab4(BuildContext context) {
    final items = [
      {'title': 'Item 1', 'subtitle': 'This is item 1 details.'},
      {'title': 'Item 2', 'subtitle': 'This is item 2 details.'},
      {'title': 'Item 3', 'subtitle': 'This is item 3 details.'},
      {'title': 'Item 4', 'subtitle': 'This is item 4 details.'},
    ];

    return Container(
      color: Colors.purple.shade50, // ✅ different page color
      padding: const EdgeInsets.all(10),
      child: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            elevation: 4, // ✅ card widget usage
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ListTile(
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text(item['title']!),
              subtitle: Text(item['subtitle']!),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Tapped ${item['title']}')),
                );
              },
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tabs = ['Tab 1', 'Tab 2', 'Tab 3', 'Tab 4'];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Tabs Demo'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: false,
          tabs: [for (final tab in tabs) Tab(text: tab)],
        ),
      ),

      // ✅ Bottom App Bar (required)
      bottomNavigationBar: BottomAppBar(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              tooltip: 'Go to Tab 1',
              onPressed: () => _tabController.animateTo(0),
              icon: const Icon(Icons.home),
            ),
            IconButton(
              tooltip: 'Go to Tab 2',
              onPressed: () => _tabController.animateTo(1),
              icon: const Icon(Icons.image),
            ),
            IconButton(
              tooltip: 'Go to Tab 3',
              onPressed: () => _tabController.animateTo(2),
              icon: const Icon(Icons.touch_app),
            ),
            IconButton(
              tooltip: 'Go to Tab 4',
              onPressed: () => _tabController.animateTo(3),
              icon: const Icon(Icons.list),
            ),
          ],
        ),
      ),

      body: TabBarView(
        controller: _tabController,
        children: [
          _tab1(context),
          _tab2(context),
          _tab3(context, tabs[2]),
          _tab4(context),
        ],
      ),
    );
  }
}
