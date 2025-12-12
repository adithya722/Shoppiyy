// lib/screens/product_details_screen.dart
import 'package:ecommerce/screens/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;
  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F0),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              // physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Icons
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white.withOpacity(0.9),
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back_ios_new, size: 18),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                        const Spacer(),
                        CircleAvatar(radius: 20, backgroundColor: Colors.white.withOpacity(0.9), child: IconButton(icon: const Icon(Icons.share, size: 19), onPressed: () {})),
                        const SizedBox(width: 12),
                        CircleAvatar(radius: 20, backgroundColor: Colors.white.withOpacity(0.9), child: IconButton(icon: const Icon(Icons.favorite_border, size: 19), onPressed: () {})),
                      ],
                    ),
                  ),

                  // Product Image + Dots
                  Stack(
                    children: [
                      Image.network(widget.product.image, height: 350, width: double.infinity, fit: BoxFit.contain),
                      Positioned(
                        bottom: 12,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(4, (i) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(shape: BoxShape.circle, color: i == 0 ? const Color(0xFFFF6D00) : Colors.grey[300]),
                          )),
                        ),
                      ),
                    ],
                  ),

                  // Content Card
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(top: 20),
                    decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        Text(widget.product.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),

                        // Price + Rating Badge + Reviews
                        Row(
                          children: [
                            Text('\$${widget.product.price.toStringAsFixed(0)}',
                                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87)),
                            const Spacer(),
                             Text('Seller: Premium Store', style: TextStyle(fontSize: 15, color: Colors.grey[700], fontWeight: FontWeight.w500)),
                      
                          ],
                        ),

                        const SizedBox(height: 8),
                        Row(
                               children: [
                                 Container(
                                  height: 25,
                                  width: 57,
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical:2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFF6D00),
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: [
                                      BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 4)),
                                    ],
                                  ),
                                  
                                  child: Row(
                                    // mainAxisSize: MainAxisSize.min,
                                    children: const [
                                      Icon(Icons.star, color: Colors.white, size: 14),
                                      SizedBox(width: 2),
                                      Text('4.3', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                                    ],
                                    
                                  ),
                                                             ),
                                                             Text("(320 Reviews)",style: TextStyle(color: const Color.fromARGB(255, 182, 182, 182),fontSize: 18),)
                               ],
                             ),
                            const SizedBox(width: 8),
                            
                         
                        const SizedBox(height: 24),

                        // Color Section
                        const Text('Color', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        Row(
                          children: [Colors.black, Colors.orange, Colors.cyan, Colors.grey].map((c) {
                            return Container(
                              margin: const EdgeInsets.only(right: 12),
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: c,
                                shape: BoxShape.circle,
                                border: Border.all(color: c == Colors.black ? const Color(0xFFFF6D00) : Colors.transparent, width: 3.5),
                                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 10)],
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 32),

                        // ELEVATED BUTTON TABS (Orange when active)
                        Row(
                          children: [
                            _buildTabButton('Description', 0),
                            const SizedBox(width: 10),
                            _buildTabButton('Specifications', 1),
                            const SizedBox(width: 10),
                            _buildTabButton('Reviews', 2),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Tab Content
                        if (selectedTab == 0)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Text(
                              widget.product.description,
                              style: TextStyle(color: Colors.grey[700], height: 1.7, fontSize: 14.8),
                            ),
                          )
                        else if (selectedTab == 1)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: Text(
                              "• Material: Premium Cotton Blend\n• Fit: Regular\n• Care: Machine Wash\n• Origin: Imported",
                              style: TextStyle(color: Colors.grey, height: 1.7, fontSize: 14.8),
                            ),
                          )
                        else if (selectedTab == 2)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: Text(
                              "Customer reviews will appear here...",
                              style: TextStyle(color: Colors.grey, height: 1.7, fontSize: 14.8),
                            ),
                          ),

                        const SizedBox(height: 140),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // FLOATING ADD TO CART BAR
            Consumer<CartProvider>(
              builder: (context, cart, child) {
                final cartItem = cart.items.firstWhere(
                  (item) => item.product.id == widget.product.id,
                  orElse: () => CartItem(product: widget.product, quantity: 1),
                );
                final int qty = cartItem.quantity;

                return Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(50),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 8)),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Quantity Controls
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 2),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove, color: Colors.white, size: 20),
                                onPressed: qty > 1
                                    ? () {
                                        final index = cart.items.indexWhere((i) => i.product.id == widget.product.id);
                                        if (index != -1) cart.decrement(index);
                                      }
                                    : null,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: Text('$qty', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                              ),
                              IconButton(
                                icon: const Icon(Icons.add, color: Colors.white, size: 20),
                                onPressed: () {
                                  final index = cart.items.indexWhere((i) => i.product.id == widget.product.id);
                                  if (index != -1) {
                                    cart.increment(index);
                                  } else {
                                    cart.addItem(widget.product);
                                  }
                                },
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 16),

                        // Add to Cart Button
                        ElevatedButton.icon(
                          onPressed: () {
                            if (!cart.items.any((i) => i.product.id == widget.product.id)) {
                              cart.addItem(widget.product);
                            }
                            Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
                          },
                          
                          label: const Text('Add to Cart', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF6D00),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // ELEVATED BUTTON TAB (Orange when active)
  Widget _buildTabButton(String title, int index) {
    final bool isActive = selectedTab == index;

    return Expanded(
      child: ElevatedButton(
        onPressed: () => setState(() => selectedTab = index),
        style: ElevatedButton.styleFrom(
          backgroundColor: isActive ? const Color(0xFFFF6D00) : Colors.transparent,
          foregroundColor: isActive ? Colors.white : const Color.fromARGB(255, 160, 160, 160),
          elevation: isActive ? 6 : 0,
          // shadowColor: isActive ? Colors.orange.withOpacity(0.5) : Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
            // side: BorderSide(color: const Color(0xFFFF6D00), width: isActive ? 0 : 2),
          ),
        ),
        child: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
      ),
    );
  }
}