import 'package:flutter/material.dart';
import 'package:shopingapp/ProductList.dart';
import 'package:shopingapp/Cart_details.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  //final List<String> filters = const ['All', 'Nike', 'Beta', 'Puma', 'Crocks'];
  int currentPage = 0;

  // late String selectedFilter;
  // @override
  // void initState() {
  //   super.initState();
  //   selectedFilter = filters[0];
  // }
  List<Widget> pages = const [ProductList(), Cartdetails()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentPage, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        selectedFontSize: 0,
        unselectedFontSize: 0,
        onTap: (value) {
          setState(() {
            currentPage = value;
          });
        },
        currentIndex: currentPage,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home, size: 30), label: ''),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart, size: 30),
            label: '',
          ),
        ],
      ),
    );
  }
}
