import 'package:flutter/material.dart';
import '../models/category.dart';
import '../services/meal_api.dart';
import '../widgets/food_image.dart';
import 'meal_list_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onSearch;
  const HomeScreen({super.key, required this.onSearch});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final api = MealApi();
  List<Category> categories = [];
  bool loading = true, error = false;
  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    setState(() {
      loading = true;
      error = false;
    });
    try {
      final data = await api.fetchCategories();
      if (mounted) setState(() => categories = data);
    } catch (_) {
      if (mounted) setState(() => error = true);
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) => RefreshIndicator(
      onRefresh: load,
      child: ListView(padding: const EdgeInsets.all(16), children: [
        const Text('DISCOVER - COOK - ENJOY',
            style: TextStyle(
                letterSpacing: 2, fontSize: 11, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: const Color(0xFF192B40),
                borderRadius: BorderRadius.circular(20)),
            child: Row(children: [
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    const Text("What's cooking today?",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text('Explore flavors from around the world.',
                        style: TextStyle(color: Colors.white70)),
                    const SizedBox(height: 12),
                    FilledButton(
                        onPressed: widget.onSearch,
                        child: const Text('Discover recipes'))
                  ])),
              const SizedBox(width: 10),
              ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: const FoodImage(
                      url: 'assets/images/kacchi.jpg', width: 105, height: 150))
            ])),
        const SizedBox(height: 16),
        Card(
            elevation: 0,
            color: Colors.white,
            child: ListTile(
                onTap: widget.onSearch,
                leading: const Icon(Icons.search),
                title: const Text('Find your favorite dish...'))),
        const SizedBox(height: 16),
        const Text('Explore categories',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        if (loading)
          const Center(child: CircularProgressIndicator())
        else if (error)
          Column(children: [
            const Text('Unable to load categories. Check your internet.'),
            OutlinedButton(onPressed: load, child: const Text('Retry'))
          ])
        else
          ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              itemBuilder: (_, i) {
                final c = categories[i];
                return Card(
                    elevation: 0,
                    color: Colors.white,
                    margin: const EdgeInsets.only(bottom: 12),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                        onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                    MealListScreen(category: c.name))),
                        child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Row(children: [
                              ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: FoodImage(
                                      url: c.image, width: 105, height: 85)),
                              const SizedBox(width: 16),
                              Expanded(
                                  child: Text(c.name,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis)),
                              const Icon(Icons.chevron_right)
                            ]))));
              }),
      ]));
}
