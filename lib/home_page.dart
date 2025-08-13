import 'package:flutter/material.dart';
// import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:badges/badges.dart' as badges;
import 'package:e_commerce/models/product.dart';
import 'package:e_commerce/product_detail_page.dart';
import 'package:e_commerce/chat_list_page.dart';
import 'package:e_commerce/widgets/category_card.dart';
import 'package:e_commerce/widgets/product_card.dart';
// import 'package:google_fonts/google_fonts.dart';

/*
Widget HomePage adalah halaman utama aplikasi e-commerce yang menampilkan:
- AppBar dengan tombol search dan cart
- Daftar kategori produk
- Daftar produk best selling
- Bottom navigation bar dengan efek melengkung
*/

// HomePage adalah StatefulWidget karena memerlukan perubahan state (untuk bottom navigation)
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Daftar produk best selling (data dummy)
  final List<Product> bestSellingProducts = [
    Product(
      id: '1',
      name: 'Nike T-Shirt',
      price: 29.99,
      image: 'assets/images/tshirt.jpg',
      rating: 4.5,
      description: 'Comfortable and stylish Nike T-Shirt.',
    ),
    Product(
      id: '2',
      name: 'Nike Cap',
      price: 20.99,
      image: 'assets/images/nikecap.jpg',
      rating: 4.5,
      description: 'Best Nike Cap of all time, used for men for sure.',
    ),
    Product(
      id: '3',
      name: 'D.O.N Issue 7',
      price: 49.99,
      image: 'assets/images/shoes.jpg',
      rating: 5.5,
      description: 'The best shoes of all time, Unisex, 100% original.',
    ),
    Product(
      id: '4',
      name: 'School Vibes Cap',
      price: 15.99,
      image: 'assets/images/school.png',
      rating: 5.5,
      description: 'School vibes cap, Feel the vibes, Unisex, 100% original.',
    ),
    Product(
      id: '5',
      name: 'Nike Air Force 1',
      price: 59.99,
      image: 'assets/images/forces.jpg',
      rating: 5.0,
      description:
          'The most popular and sustainable shoes of all time, Unisex, 100% original.',
    ),
    Product(
      id: '6',
      name: 'Chill Hoodie',
      price: 59.99,
      image: 'assets/images/hoodie.jpg',
      rating: 4.0,
      description:
          'Feel the chilling vibes from the Chill Hoodie, Unisex, 100% original.',
    ),
    Product(
      id: '7',
      name: 'Denim Jeans',
      price: 20.99,
      image: 'assets/images/jeans.jpg',
      rating: 5.5,
      description:
          'The best denim jeans of all time, Unisex, 100% original.',
    ),
    // Produk lainnya...
  ];

  /*
  Method build() adalah method wajib yang harus diimplementasikan dalam setiap widget.
  Method ini dipanggil oleh Flutter untuk membangun tampilan widget.
  BuildContext context: Berisi informasi tentang lokasi widget dalam pohon widget.
  */
  @override
  Widget build(BuildContext context) {
    // Scaffold adalah struktur dasar layout material design
    return Scaffold(
      // AppBar: Bagian atas halaman yang berisi judul dan action buttons
      appBar: AppBar(
        title: const Text('Discover'),
        actions: [
          SizedBox(
            width: 15,
          ),
          // Tombol cart dengan badge (notifikasi jumlah item)
          IconButton(
            icon: badges.Badge(
              badgeContent: const Text(
                '1', // Jumlah item di cart
                style: TextStyle(color: Colors.white),
              ),
              child: const FaIcon(FontAwesomeIcons.message),
            ),
            onPressed: () {
              // Navigasi ke halaman cart ketika tombol ditekan
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ChatListPage()),
              );
            },
          ),
        ],
      ),

      // Body: Konten utama halaman
      body: SingleChildScrollView(
        // SingleChildScrollView memungkinkan scrolling ketika konten melebihi layar
        child: Padding(
          padding: const EdgeInsets.all(16.0), // Padding di sekitar konten
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start, // Penataan anak ke kiri
            children: [
              // Bagian Kategori
              const Text(
                'Categories',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16), // Spacer
              // ListView horizontal untuk kategori
              SizedBox(
                height: 120, // Tinggi tetap untuk list kategori
                child: ListView(
                  scrollDirection: Axis.horizontal, // Scroll horizontal
                  children: const [
                    // Widget CategoryCard untuk setiap kategori
                    CategoryCard(
                      title: 'Shoes',
                      icon: FaIcon(FontAwesomeIcons.shoePrints),
                      color: Colors.black,
                    ),
                    CategoryCard(
                      title: 'Shirt',
                      icon: FaIcon(FontAwesomeIcons.shirt),
                      color: Colors.black,
                    ),
                    CategoryCard(
                      title: 'Outwear',
                      icon: FaIcon(FontAwesomeIcons.suitcase),
                      color: Colors.black,
                    ),
                    CategoryCard(
                      title: 'Pants',
                      icon: FaIcon(FontAwesomeIcons.peopleLine),
                      color: Colors.black,
                    ),
                    // Kategori lainnya...
                  ],
                ),
              ),

              const SizedBox(height: 24), // Spacer
              // Bagian Best Selling
              const Text(
                'Best Selling',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16), // Spacer
              // GridView untuk menampilkan produk best selling
              GridView.builder(
                shrinkWrap: true, // Menyesuaikan tinggi dengan konten
                physics:
                    const NeverScrollableScrollPhysics(), // Non-aktifkan scroll di dalam grid
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 kolom
                  crossAxisSpacing: 16, // Spasi antar kolom
                  mainAxisSpacing: 16, // Spasi antar baris
                  childAspectRatio: 0.8, // Rasio tinggi terhadap lebar item
                ),
                itemCount: bestSellingProducts.length, // Jumlah produk
                itemBuilder: (context, index) {
                  // Widget ProductCard untuk setiap produk
                  return ProductCard(
                    product: bestSellingProducts[index],
                    onTap: () {
                      // Navigasi ke halaman detail produk ketika diklik
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailPage(
                            product: bestSellingProducts[index],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
