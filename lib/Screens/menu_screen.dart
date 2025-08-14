/*import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/menu_item.dart';
import '../utils/app_colors.dart';

class MenuScreen extends StatefulWidget {
  static const String route = '/menu';
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String _displayName = 'Guest';
  final _search = TextEditingController();
  List<MenuItemModel> items = const [
    MenuItemModel(name: 'Gathiya', price: 120.0, unit: '/100 grams', imageUrl: 'assets/images/items/gathiya.png'),
    MenuItemModel(name: 'Fafada', price: 100.0, unit: '/100 grams', imageUrl: 'assets/images/items/fafada.png'),
    MenuItemModel(name: 'Jalebi', price: 160.0, unit: '/100 grams', imageUrl: 'assets/images/items/jalebi.png'),
    MenuItemModel(name: 'Papdi', price: 90.0, unit: '/100 grams', imageUrl: 'assets/images/items/papdi.png'),
    MenuItemModel(name: 'Khaman', price: 150.0, unit: '/100 grams', imageUrl: 'assets/images/items/khaman.png'),
    MenuItemModel(name: 'Thepla', price: 130.0, unit: '/100 grams', imageUrl: 'assets/images/items/thepla.png'),
    MenuItemModel(name: 'Samosa', price: 20.0, unit: '/Piece', imageUrl: 'assets/images/items/samosa.png'),
    MenuItemModel(name: 'Kachori', price: 20.0, unit: '/Piece', imageUrl: 'assets/images/items/kachori.png'),
  ];

  @override
  void initState() {
    super.initState();
    _loadName();
  }

  Future<void> _loadName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _displayName = prefs.getString('userName') ?? 'Guest';
    });
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = items
        .where((e) =>
            e.name.toLowerCase().contains(_search.text.toLowerCase().trim()))
        .toList();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(72),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: AppBar(
                backgroundColor: Colors.white.withOpacity(0.35),
                titleSpacing: 0,
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 60, // increased from 36
                      height: 60, // increased from 36
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white.withOpacity(0.6),
                        border: Border.all(color: Colors.white54, width: 1),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Image.asset(
                          'assets/images/logo.png',
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) =>
                              const Icon(Icons.fastfood),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _displayName,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.white70,
                      child: Icon(Icons.person, size: 20, color: Colors.black87),
                    ),
                  ],
                ),
                centerTitle: true,
              ),
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 100, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _search,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search items',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                      color: AppColors.primaryGreen, width: 1.4),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.only(bottom: 8),
                itemCount: filtered.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.74,
                ),
                itemBuilder: (_, i) => _MenuCard(item: filtered[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuCard extends StatefulWidget {
  final MenuItemModel item;
  const _MenuCard({required this.item});

  @override
  State<_MenuCard> createState() => _MenuCardState();
}

class _MenuCardState extends State<_MenuCard> {
  bool _added = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: const Color(0xFFF2F6F3),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(
                      widget.item.imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          const Center(child: Icon(Icons.fastfood)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.item.name,
                  style: Theme.of(context).textTheme.bodyLarge,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '₹ ${widget.item.price.toStringAsFixed(0)}',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.deepOrange, // price color changed to red
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ),
                  SizedBox(
                    height: 38,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _added
                            ? Colors.green.shade700 // dark green when added
                            : Colors.green.shade400, // light green when not added
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: _added ? 0 : 2,
                      ),
                      onPressed: () {
                        setState(() {
                          _added = !_added;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(_added
                                ? 'Added ${widget.item.name}'
                                : 'Removed ${widget.item.name}'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      child: Text(
                        _added ? 'Added' : 'Add',
                        style: const TextStyle(color: Colors.white), // text color white
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}*/

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/menu_item.dart';
import '../utils/app_colors.dart';

class MenuScreen extends StatefulWidget {
  static const String route = '/menu';
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String _displayName = 'Guest';
  final _search = TextEditingController();
  List<MenuItemModel> items = const [
    MenuItemModel(name: 'Gathiya', price: 120.0, unit: '/100 grams', imageUrl: 'assets/images/items/gathiya.png'),
    MenuItemModel(name: 'Fafada', price: 100.0, unit: '/100 grams', imageUrl: 'assets/images/items/fafada.png'),
    MenuItemModel(name: 'Jalebi', price: 160.0, unit: '/100 grams', imageUrl: 'assets/images/items/jalebi.png'),
    MenuItemModel(name: 'Papdi', price: 90.0, unit: '/100 grams', imageUrl: 'assets/images/items/papdi.png'),
    MenuItemModel(name: 'Khaman', price: 150.0, unit: '/100 grams', imageUrl: 'assets/images/items/khaman.png'),
    MenuItemModel(name: 'Thepla', price: 130.0, unit: '/100 grams', imageUrl: 'assets/images/items/thepla.png'),
    MenuItemModel(name: 'Samosa', price: 20.0, unit: '/Piece', imageUrl: 'assets/images/items/samosa.png'),
    MenuItemModel(name: 'Kachori', price: 20.0, unit: '/Piece', imageUrl: 'assets/images/items/kachori.png'),
  ];

  @override
  void initState() {
    super.initState();
    _loadName();
  }

  Future<void> _loadName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _displayName = prefs.getString('userName') ?? 'Guest';
    });
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = items
        .where((e) =>
            e.name.toLowerCase().contains(_search.text.toLowerCase().trim()))
        .toList();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: AppBar(
                backgroundColor: Colors.white.withOpacity(0.35),
                titleSpacing: 0,
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white.withOpacity(0.6),
                        border: Border.all(color: Colors.white54, width: 1),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Image.asset(
                          'assets/images/logo.png',
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) =>
                              const Icon(Icons.fastfood),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _displayName,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.white70,
                      child: Icon(Icons.person, size: 20, color: Colors.black87),
                    ),
                  ],
                ),
                centerTitle: true,
              ),
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 100, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _search,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search items',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                      color: AppColors.primaryGreen, width: 1.4),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.only(bottom: 8),
                itemCount: filtered.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.74,
                ),
                itemBuilder: (_, i) => _MenuCard(item: filtered[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuCard extends StatefulWidget {
  final MenuItemModel item;
  const _MenuCard({required this.item});

  @override
  State<_MenuCard> createState() => _MenuCardState();
}

class _MenuCardState extends State<_MenuCard> {
  bool _added = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: const Color(0xFFF2F6F3),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(
                      widget.item.imageUrl ?? '',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          const Center(child: Icon(Icons.fastfood)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Name + Add Button Row
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.item.name,
                      style: Theme.of(context).textTheme.bodyLarge,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(
                    height: 32,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _added
                            ? Colors.green.shade700
                            : Colors.green.shade400,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                      ),
                      onPressed: () {
                        setState(() {
                          _added = !_added;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(_added
                                ? 'Added ${widget.item.name}'
                                : 'Removed ${widget.item.name}'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      child: Text(
                        _added ? 'Added' : 'Add',
                        style: const TextStyle(color: Colors.white, fontSize: 13),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // Price + Unit
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '₹ ${widget.item.price.toStringAsFixed(0)}${widget.item.unit ?? ''}',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.deepOrange,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
