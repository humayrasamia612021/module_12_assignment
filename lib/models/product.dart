import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final double price;
  final String category;
  final IconData icon;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.icon,
  });
}

const List<Product> allProducts = [
  Product(
    id: 'p1',
    name: 'Wireless Headphones',
    price: 2500,
    category: 'Electronics',
    icon: Icons.headphones,
  ),
  Product(
    id: 'p2',
    name: 'Smart Watch',
    price: 3200,
    category: 'Electronics',
    icon: Icons.watch,
  ),
  Product(
    id: 'p3',
    name: 'Running Shoes',
    price: 1800,
    category: 'Fashion',
    icon: Icons.directions_run,
  ),
  Product(
    id: 'p4',
    name: 'Travel Backpack',
    price: 1200,
    category: 'Fashion',
    icon: Icons.backpack,
  ),
  Product(
    id: 'p5',
    name: 'Coffee Maker',
    price: 2200,
    category: 'Home',
    icon: Icons.coffee_maker,
  ),
  Product(
    id: 'p6',
    name: 'Table Lamp',
    price: 900,
    category: 'Home',
    icon: Icons.light,
  ),
  Product(
    id: 'p7',
    name: 'Story Book',
    price: 450,
    category: 'Books',
    icon: Icons.menu_book,
  ),
  Product(
    id: 'p8',
    name: 'Water Bottle',
    price: 350,
    category: 'Sports',
    icon: Icons.local_drink,
  ),
];