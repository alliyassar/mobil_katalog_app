import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = "All";

  @override
  Widget build(BuildContext context) {
    final displayedProducts = selectedCategory == "All"
        ? MockData.products
        : MockData.products.where((p) => p.category == selectedCategory).toList();

    return Scaffold(
      backgroundColor: Colors.white, // Daha ferah bir beyaz
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Discover", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text("Find your perfect device", style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 15),
            decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10)),
            child: IconButton(
              onPressed: () => Navigator.pushNamed(context, '/cart').then((_) => setState(() {})),
              icon: const Icon(Icons.shopping_bag_outlined, color: Colors.black),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView( // Kaydırma desteği
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Arama Çubuğu (Yönergedeki gibi)
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search products...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                ),
              ),
            ),

            // 2. Özel İndirim Banner'ı (Yönergedeki görselin aynısı)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  'https://wantapi.com/assets/banner.png', // Yönergedeki URL'yi kullandım
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 150, color: Colors.black12, child: const Center(child: Text("Special Offers")),
                  ),
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.all(15.0),
              child: Text("Categories", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),

            // 3. Kategoriler (ChoiceChip'leri modernize ettik)
            SizedBox(
              height: 45,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 15),
                itemCount: MockData.categories.length,
                itemBuilder: (context, index) {
                  String cat = MockData.categories[index];
                  bool isSelected = selectedCategory == cat;
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: ChoiceChip(
                      label: Text(cat),
                      selected: isSelected,
                      onSelected: (val) => setState(() => selectedCategory = cat),
                      selectedColor: Colors.black,
                      labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
                      backgroundColor: Colors.grey[100],
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      showCheckmark: false,
                    ),
                  );
                },
              ),
            ),

            // 4. Ürün Listesi
            GridView.builder(
              padding: const EdgeInsets.all(15),
              shrinkWrap: true, // Scroll içinde scroll için lazım
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, childAspectRatio: 0.75, crossAxisSpacing: 15, mainAxisSpacing: 15),
              itemCount: displayedProducts.length,
              itemBuilder: (context, index) {
                return ProductCard(
                  product: displayedProducts[index],
                  onTap: () => Navigator.pushNamed(context, '/detail', arguments: displayedProducts[index]),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}