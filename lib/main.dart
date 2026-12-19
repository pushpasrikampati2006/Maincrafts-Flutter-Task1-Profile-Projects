import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pushpa Sri Profile',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;
  final projects = [
    ['Voice Assistant', 'Python voice assistant built during Oasis Infobyte internship.', 'Python'],
    ['SpendSmart App Design', 'Expense tracking app design project.', 'Flutter, UI Design'],
    ['SQL Employee Analysis', 'Employee data analysis using SQL queries.', 'SQL, MySQL'],
    ['Mini Data Pipeline', 'Small data pipeline for cleaning and processing data.', 'Python, Data Analytics'],
    ['Java Employee Management', 'Employee management system using OOP concepts.', 'Java, OOP'],
    ['Python Fullstack User Management', 'User management application built with Python.', 'Python'],
  ];

  void addProject() {
    final title = TextEditingController();
    final desc = TextEditingController();
    final tech = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add Project'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: title, decoration: const InputDecoration(labelText: 'Project title')),
          TextField(controller: desc, decoration: const InputDecoration(labelText: 'Description')),
          TextField(controller: tech, decoration: const InputDecoration(labelText: 'Technologies')),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (title.text.isNotEmpty) {
                setState(() => projects.add([title.text, desc.text, tech.text]));
              }
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  Widget section(String title, List<String> items) {
    return Card(
      margin: const EdgeInsets.only(top: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...items.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text('• $e'),
              )),
        ]),
      ),
    );
  }

  Widget profileTab() {
    final skills = ['Python', 'Flutter', 'Dart', 'SQL', 'MySQL', 'PostgreSQL', 'Data Analytics', 'Machine Learning', 'Java', 'C'];
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const CircleAvatar(radius: 55, child: Text('PS', style: TextStyle(fontSize: 36))),
        const SizedBox(height: 16),
        const Text('Kampati Pushpa Sri', textAlign: TextAlign.center, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        const Text('Data Science & Flutter Enthusiast | Python Developer', textAlign: TextAlign.center),
        const SizedBox(height: 8),
        const Text('B.Tech CSE, Vignan\'s Institute of Management and Technology for Women (2023 - 2027)', textAlign: TextAlign.center),
        const Text('LinkedIn: linkedin.com/in/kampati-pushpa-sri-39b212385', textAlign: TextAlign.center),
        const Text('GitHub: github.com/pushpasrikampati2006', textAlign: TextAlign.center),
        section('Skills', skills),
        section('Experience', [
          'Data Science & Data Analytics Intern - Maincrafts Technology',
          'Python Programming Intern - Oasis Infobyte',
        ]),
        section('Certifications', [
          'Python (Basic) - HackerRank',
          'SQL (Basic) - HackerRank',
          'Power BI Workshop - Be10x',
          'Claude Powered AI Tools Workshop - Be10x',
        ]),
      ],
    );
  }

  Widget projectsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: projects.length,
      itemBuilder: (_, i) => Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: ListTile(
          leading: const Icon(Icons.folder, color: Colors.blue),
          title: Text(projects[i][0], style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text('${projects[i][1]}\nTech: ${projects[i][2]}'),
          isThreeLine: true,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(index == 0 ? 'My Profile' : 'My Projects')),
      body: index == 0 ? profileTab() : projectsTab(),
      floatingActionButton: index == 1
          ? FloatingActionButton(onPressed: addProject, child: const Icon(Icons.add))
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
          NavigationDestination(icon: Icon(Icons.work), label: 'Projects'),
        ],
      ),
    );
  }
}