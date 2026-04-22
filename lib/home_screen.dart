import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color primaryBlue = Color(0xFF0B5ED7);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryBlue,
      body: Column(
        children: [
          /// 🔵 HEADER
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 22,
                    backgroundImage:
                        AssetImage('assets/images/profil.jpeg'),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hello",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        "zoroo",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),

                  /// 🔔 BELL ICON (ASSET)
                 SvgPicture.asset(
                   'assets/icons/bell.svg',
                   height: 24,
                 )
                ],
              ),
            ),
          ),

          /// ⚪ BODY PUTIH MELENGKUNG
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// TEXT UTAMA
                    const Text(
                      "Find your happiness",
                      style: TextStyle(fontSize: 22),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "with Us",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: primaryBlue,
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// SEARCH BAR
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Find some place",
                        prefixIcon: const Icon(Icons.search, color: Colors.grey),

                        filled: true,
                        fillColor: const Color(0xFFF5F5F5),

                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(50),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(50),
                          borderSide: BorderSide(color: Colors.grey.shade400),
                        ),

                        contentPadding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                    const SizedBox(height: 24),

                    Row(
                      children: [
                        const Text(
                          "Popular Destination",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () {},
                          child: const Text(
                            "View all",
                            style:
                                TextStyle(color: primaryBlue),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    /// DESTINATION LIST
                    SizedBox(
                      height: 280,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          destinationCard(
                            context,
                            image:
                                'assets/images/disneyland.png',
                            title: 'DisneyLand Japan',
                            location: 'Tokyo, Japan',
                            rating: '4.7',
                            tags: const ['Japan', 'Disneyland'],
                          ),
                          destinationCard(
                            context,
                            image:
                                'assets/images/eiffel.jpeg',
                            title: 'Eiffel Tower',
                            location: 'Paris, France',
                            rating: '4.8',
                            tags: const ['French', 'Europe'],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🧳 DESTINATION CARD
  Widget destinationCard(
    BuildContext context, {
    required String image,
    required String title,
    required String location,
    required String rating,
    required List<String> tags,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailScreen(
              image: image,
              title: title,
              location: location,
              rating: rating,
            ),
          ),
        );
      },
      child: Container(
        width: 220,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// IMAGE (LEBIH PANJANG)
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(
                      top: Radius.circular(20)),
              child: Image.asset(
                image,
                height: 170,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  /// TAG CAPSULE
                 Wrap(
                   spacing: 6,
                   runSpacing: 6,
                   children: tags.map(
                     (e) => Container(
                       padding: const EdgeInsets.symmetric(
                         horizontal: 12,
                         vertical: 6,
                       ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: primaryBlue,
                          width: 1,
                        ),
                      ),
                      child: Text(
                        e,
                        style: const TextStyle(
                          color: primaryBlue,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ).toList(),
                 ),
                  const SizedBox(height: 8),

                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      /// MAP ICON (ASSET)
                      Image.asset(
                        'assets/icons/location.png',
                        height: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        location,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      const Spacer(),
                      const Icon(Icons.star,
                          size: 14,
                          color: Colors.orange),
                      Text(rating),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
