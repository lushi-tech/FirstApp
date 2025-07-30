import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app/screens/cart_page.dart';
import 'package:app/models/course.dart';
import 'package:app/providers/cart_provider.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  Widget buildCourseSection(
    BuildContext context,
    String title,
    List<Map<String, String>> properties,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(
          child: Text(
            title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: properties.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            final property = properties[index];
            return Consumer<CartProvider>(
              builder: (context, cartProvider, child) {
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                  child: Column(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              property['image']!,
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Column(
                          children: [
                            Text(
                              property['location']!,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${property['price']} - ${property['area']}',
                              style: const TextStyle(
                                fontSize: 14,
                                fontStyle: FontStyle.italic,
                                color: Color.fromARGB(255, 10, 10, 10),
                              ),
                            ),
                            const SizedBox(height: 8),
                            ElevatedButton.icon(
                              onPressed: () {
                                final course = Course(
                                  title: title,
                                  price: property['price']!,
                                  image: property['image']!,
                                  label: property['location']!,
                                );
                                cartProvider.addToCart(course);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Added to cart'),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.add_shopping_cart),
                              label: const Text('Add to Cart'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color.fromARGB(255, 118, 222, 86),
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Properties'),
        centerTitle: true,
        elevation: 2,
        backgroundColor: const Color.fromARGB(255, 118, 222, 86),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartPage()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 24),
            buildCourseSection(
              context,
              "Tirane",
              [
                {
                  'image': 'images/property-1.jpg',
                  'location': 'Komuna e Parisit',
                  'price': '79.99€',
                  'area': '1200 m²',
                },
                {
                  'image': 'images/property-2.jpg',
                  'location': 'Don Bosko',
                  'price': '84.99€',
                  'area': '1100 m²',
                },
              ],
            ),
            const SizedBox(height: 50),
            buildCourseSection(
              context,
              "Durres",
              [
                {
                  'image': 'images/carousel-1.jpg',
                  'location': 'Plazhi i Durresit',
                  'price': '59.99€',
                  'area': '1000 m²',
                },
                {
                  'image': 'images/carousel-2.jpg',
                  'location': 'Golem',
                  'price': '62.99€',
                  'area': '950 m²',
                },
                {
                  'image': 'images/carousel-2.jpg',
                  'location': 'Gjepalaj',
                  'price': '67.99€',
                  'area': '1100 m²',
                },
                {
                  'image': 'images/carousel-2.jpg',
                  'location': 'Arapaj',
                  'price': '64.99€',
                  'area': '1020 m²',
                },
              ],
            ),
            const SizedBox(height: 24),
            buildCourseSection(
              context,
              "Shkoder",
              [
                {
                  'image': 'images/carousel-1.jpg',
                  'location': 'Dobrac',
                  'price': '179.99€',
                  'area': '1300 m²',
                },
                {
                  'image': 'images/carousel-2.jpg',
                  'location': 'Shiroke',
                  'price': '174.99€',
                  'area': '1250 m²',
                },
                {
                  'image': 'images/carousel-2.jpg',
                  'location': 'Bardhaj',
                  'price': '169.99€',
                  'area': '1150 m²',
                },
                {
                  'image': 'images/carousel-2.jpg',
                  'location': 'Shtoj i Ri',
                  'price': '164.99€',
                  'area': '1200 m²',
                },
              ],
            ),
          ],
        ),
      ),
    );
  }
}
