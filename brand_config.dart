import 'package:flutter/material.dart';

/// ===========================================================================
/// BRAND CONFIG - the ONLY file you edit to rebrand the app.
/// Change the name, tagline, logo, colors, categories, links and countries
/// here. Nothing brand-specific is hardcoded anywhere else in the codebase.
/// (Offers, banners and social links can also be overridden from Firestore
/// `settings/home` once the admin panel exists in Phase 5.)
/// ===========================================================================
class BrandCategory {
  final String name;
  final IconData icon;
  const BrandCategory(this.name, this.icon);
}

class BrandColors {
  static const primary = Color(0xFF1E3FD8); // royal blue
  static const primaryDark = Color(0xFF0B2AAE);
  static const navy = Color(0xFF061A6B);
  static const tint = Color(0xFFE8EEFF); // light blue tile background
  static const accent = Color(0xFFFFC107); // deals / yellow CTA
  static const orange = Color(0xFFFF6A00); // add-to-cart / loader ring
  static const danger = Color(0xFFFF3B5C);
  static const background = Color(0xFFF4F6FD);
  static const surface = Colors.white;
  static const text = Color(0xFF0F172A);
  static const textMuted = Color(0xFF64748B);
}

class BrandConfig {
  // Identity
  static const brandName = 'BIGNO';
  static const tagline = 'Shop Beyond Limits!';
  static const logoPath = 'assets/images/logo.png';

  // Commerce
  static const currency = 'Rs.';
  static const supportedCountries = <String>[
    'Pakistan', 'United Arab Emirates', 'Saudi Arabia', 'United Kingdom',
    'United States', 'Canada', 'Australia', 'Germany',
  ];

  // Categories (name + icon) - drives the home grid and the Categories tab
  static const categories = <BrandCategory>[
    BrandCategory('Fashion Men', Icons.checkroom),
    BrandCategory('Fashion Women', Icons.dry_cleaning),
    BrandCategory('Shoes Sneakers', Icons.directions_run),
    BrandCategory('Watches Jewellery', Icons.watch),
    BrandCategory('Cosmetics Beauty', Icons.face_retouching_natural),
    BrandCategory('Mobiles Electronics', Icons.smartphone),
    BrandCategory('Home Kitchen', Icons.kitchen),
    BrandCategory('Furniture Decor', Icons.weekend),
    BrandCategory('Kids Baby', Icons.child_care),
    BrandCategory('Bags', Icons.shopping_bag),
    BrandCategory('Sports Fitness', Icons.fitness_center),
    BrandCategory('Grocery', Icons.local_grocery_store),
  ];

  // Scrolling offer strip (admin can override via Firestore settings/home.offers)
  static const defaultOffers = <String>[
    'Free shipping over \$50',
    '12.12 Grand Year End Sale',
    'Up to 60% OFF',
    'Worldwide delivery',
    'Extra 8% OFF with voucher',
  ];

  // Social + WhatsApp (replace with your real links)
  static const facebookUrl = 'https://facebook.com/your.page';
  static const youtubeUrl = 'https://youtube.com/@your-channel';
  static const tiktokUrl = 'https://tiktok.com/@your.account';
  static const instagramUrl = 'https://instagram.com/your.account';
  static const whatsappNumber = '920000000000'; // country code, no + or spaces
  static const whatsappChannelUrl = 'https://whatsapp.com/channel/your-channel-id';
}
