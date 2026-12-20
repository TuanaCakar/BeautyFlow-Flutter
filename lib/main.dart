import 'package:flutter/material.dart';
final List<Map<String, String>> cartItems = [];
void main() {
  runApp(const BeautyFlowApp());
}

class BeautyFlowApp extends StatelessWidget {
  const BeautyFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BeautyFlow Mobile',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB76E85),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF9F5),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BeautyFlow'),
        centerTitle: true,
        backgroundColor: const Color(0xFFF4DCE3),
        actions: [
  IconButton(
    icon: const Icon(Icons.shopping_bag_outlined),
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const CartPage(),
        ),
      );
    },
  ),
],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: const Color(0xFFF4DCE3),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.spa_outlined,
                  size: 55,
                  color: Color(0xFFB76E85),
                ),
                SizedBox(height: 15),
                Text(
                  'Güzelliğine değer kat.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text('Güzellik dünyasını keşfet!'),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Popüler Ürünler',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 190,
            children: [
              productCard(
                context,
                'Nemlendirici Krem',
                'Cilt Bakımı',
                '450 TL',
                Icons.water_drop_outlined,
              ),
              productCard(
                context,
                'Mat Ruj',
                'Makyaj',
                '320 TL',
                Icons.favorite_outline,
              ),
              productCard(
                context,
                'Gül Parfümü',
                'Parfüm',
                '850 TL',
                Icons.local_florist_outlined,
              ),
              productCard(
                context,
                'C Vitamini Serumu',
                'Cilt Bakımı',
                '590 TL',
                Icons.spa_outlined,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget productCard(
    BuildContext context,
    String name,
    String category,
    String price,
    IconData icon,
  ) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductDetailPage(
                name: name,
                category: category,
                price: price,
                icon: icon,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: const Color(0xFFB76E85)),
              const SizedBox(height: 8),
              Text(name, textAlign: TextAlign.center, maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(category, maxLines: 1, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 8),
              Text(price, style: const TextStyle(color: Color(0xFFB76E85),
                fontWeight: FontWeight.bold, fontSize: 17)),
            ],
          ),
        ),
      ),
    );
  }
}

class ProductDetailPage extends StatelessWidget {
  final String name;
  final String category;
  final String price;
  final IconData icon;

  const ProductDetailPage({
    super.key,
    required this.name,
    required this.category,
    required this.price,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürün Detayı'),
        backgroundColor: const Color(0xFFF4DCE3),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  color: const Color(0xFFF4DCE3),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Icon(
                  icon,
                  size: 90,
                  color: const Color(0xFFB76E85),
                ),
              ),
              const SizedBox(height: 25),
              Text(
                name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(category),
              const SizedBox(height: 15),
              Text(
                price,
                style: const TextStyle(
                  fontSize: 25,
                  color: Color(0xFFB76E85),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Güzellik ve bakım rutininizi tamamlayın.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () {
  cartItems.add({
    'name': name,
    'category': category,
    'price': price,
  });

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('$name sepete eklendi.'),
    ),
  );
},
                icon: const Icon(Icons.shopping_bag),
                label: const Text('Sepete Ekle'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sepetim'),
        backgroundColor: const Color(0xFFF4DCE3),
      ),
      bottomNavigationBar: Container(
  padding: const EdgeInsets.all(20),
  color: const Color(0xFFF4DCE3),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(
        'Toplam: ${cartItems.fold<int>(0, (total, item) => total + (int.tryParse(item['price']!.replaceAll(' TL', '')) ?? 0))} TL',
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 12),
      ElevatedButton.icon(
        onPressed: cartItems.isEmpty
            ? null
            : () {
                setState(() {
                  cartItems.clear();
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Siparişiniz başarıyla oluşturuldu!'),
                  ),
                );
              },
        icon: const Icon(Icons.check_circle_outline),
        label: const Text('Siparişi Tamamla'),
      ),
    ],
  ),
),
  
      body: cartItems.isEmpty
          ? const Center(
              child: Text('Sepetiniz henüz boş.'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];

                return Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.shopping_bag_outlined,
                    ),
                    title: Text(item['name'] ?? ''),
                    subtitle: Text(item['price'] ?? ''),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        setState(() {
                          cartItems.removeAt(index);
                        });
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
