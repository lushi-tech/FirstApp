import 'package:flutter/material.dart';
import 'package:app/screens/categories_screen.dart';
import 'package:app/widgets/drawer_widget.dart';

import 'package:provider/provider.dart';
import 'package:app/models/course.dart';
import 'package:app/providers/cart_provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final List<Map<String, String>> userFeedback = [
    {
      'name': 'Lumturie Dibra',
      'text': '“I would really recommend Glamour service because of the proffesionalism and customer care. Very good 10/10!.”',
      'image': 'images/team-1.jpg',
    },
    {
      'name': 'Florian Deda',
      'text': '“If you want to find the best home for you and your family, and you want to be happy with it, I suggest Glamour Home.”',
      'image': 'images/team-2.jpg',
    },
    {
      'name': 'Shpend Vukaj',
      'text': '“The Glamour srvice have reaned my loyalty.”',
      'image': 'images/team-4.jpg',
    },
  ];

  final List<Map<String, String>> courses = [
    {
      'title': 'Computer Organization and Architecture',
      'image': 'computer org.jpg',
    },
    {'title': 'Digital Marketing', 'image': 'digital marketing.jpg'},
    {'title': 'Learn Python', 'image': 'python.jpg'},
  ];

  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 118, 222, 86),
        centerTitle: true,
        title: const Text(
          'Glamur Home',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Image.asset(
              'images/logo.webp',
              height: 30,
              width: 30,
            ),
          ),
        ],
      ),
      drawer: AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    'images/homePage.jpg',
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: const [
                    Text(
                      'FIND A PERFECT HOME TO LIVE WITH YOUR FAMILY',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 121, 85, 72),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Welcome to GLAMOUR, where we redefine the art of comfortable living. Our team is dedicated to ensuring your search for the perfect home is not just a process but an exciting journey.',
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.5,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 30),

            Center(
              child: GestureDetector(
                onTapDown: (_) => setState(() => _scale = 1.2),
                onTapUp: (_) => setState(() => _scale = 1.0),
                onTapCancel: () => setState(() => _scale = 1.0),
                child: AnimatedScale(
                  scale: _scale,
                  duration: const Duration(milliseconds: 200),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CategoriesScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 118, 222, 86),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Property List'),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Center(
              child: Column(
                children: [
                  Text(
                    'Our Clients Say!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Here are the customer reviews',
                    style: TextStyle(
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      color: Colors.black54,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            ...userFeedback.map(
              (feedback) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 209, 189, 179),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundImage: AssetImage(feedback['image']!),
                        radius: 24,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              feedback['name']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              feedback['text']!,
                              style: const TextStyle(
                                fontSize: 14,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Featured Properties',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 118, 222, 86),
              ),
            ),
            const SizedBox(height: 16),

            LayoutBuilder(
  builder: (context, constraints) {
    int crossAxisCount = 2;
    double width = constraints.maxWidth;

    if (width < 600) {
      crossAxisCount = 1; // smartphone
    } else if (width < 900) {
      crossAxisCount = 2; // tablet
    } else {
      crossAxisCount = 3; // desktop
    }

    return GridView.builder(
      itemCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 0.75, 
      ),
      itemBuilder: (context, index) {
        final properties = [
          {
            'image': 'images/carousel-1.jpg',
            'title': 'Modern Apartment',
            'location': 'Downtown',
            'price': '\$1,200/month',
          },
          {
            'image': 'images/carousel-2.jpg',
            'title': 'Cozy Studio',
            'location': 'City Center',
            'price': '\$800/month',
          },
          {
            'image': 'images/header.jpg',
            'title': 'Luxury Villa',
            'location': 'Suburbs',
            'price': '\$2,500/month',
          },
          {
            'image': 'images/property-2.jpg',
            'title': 'Family Home',
            'location': 'Greenfield',
            'price': '\$1,600/month',
          },
        ];

        final item = properties[index];
        return PropertyCard(
          imagePath: item['image']!,
          title: item['title']!,
          location: item['location']!,
          price: item['price']!,
        );
      },
    );
  },
),


            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

class PropertyCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String location;
  final String price;

  const PropertyCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.location,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.asset(
              imagePath,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  location,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  price,
                  style: const TextStyle(
                    color: Color.fromARGB(255, 118, 222, 86),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 12),

                // Butoni për të shtuar në shportë
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      final cartProvider = Provider.of<CartProvider>(
                        context,
                        listen: false,
                      );

                      final course = Course(
                        title: title,
                        price: price,
                        image: imagePath,
                        label: location,
                      );

                      cartProvider.addToCart(course);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Added "$title" to cart!'),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add_shopping_cart_outlined),
                    label: const Text('Add to Cart'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 118, 222, 86),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

