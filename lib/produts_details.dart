import 'package:flutter/material.dart';
import 'package:shopingapp/CartProvider.dart';
import 'package:provider/provider.dart';

//import 'package:shopingapp/global_variables.dart';

class ProdutsDetailsPages extends StatefulWidget {
  final Map<String, dynamic> products;

  const ProdutsDetailsPages({super.key, required this.products});

  @override
  State<ProdutsDetailsPages> createState() => _ProdutsDetailsPagesState();
}

class _ProdutsDetailsPagesState extends State<ProdutsDetailsPages> {
  int selectedSize = 0;

  @override
  Widget build(BuildContext context) {
    void ontap() {
      if (selectedSize != 0) {
        Provider.of<CartProvider>(context, listen: false).addProduct({
          'id': widget.products['id'],
          'title': widget.products['title'],
          'price': widget.products['price'],
          'imageUrl': widget.products['imageUrl'],
          'company': widget.products['compmay'],
          'sizes': selectedSize,
        });
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Item added Successfully')));
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Please Select Size')));
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text('Details'), centerTitle: true),
      body: Column(
        children: [
          Text(
            widget.products['title'] as String,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Image.asset(widget.products['imageUrl'] as String),
          ),
          Spacer(flex: 2),
          Container(
            width: double.infinity,
            height: 250,
            decoration: BoxDecoration(
              color: Color.fromRGBO(245, 247, 249, 1),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Column(
              children: [
                Text(
                  '\$${widget.products['price']}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 60,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: (widget.products['sizes'] as List<int>).length,
                    itemBuilder: (context, index) {
                      final size =
                          (widget.products['sizes'] as List<int>)[index];
                      return Padding(
                        padding: const EdgeInsets.all(10),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedSize = size;
                            });
                          },
                          child: Chip(
                            backgroundColor: selectedSize == size
                                ? Theme.of(context).colorScheme.primary
                                : Color.fromRGBO(245, 247, 249, 1),
                            label: Text(size.toString()),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: ElevatedButton.icon(
                      onPressed: ontap,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        minimumSize: Size(double.infinity, 40),
                      ),
                      icon: Icon(Icons.shopping_cart, color: Colors.black),
                      label: Text(
                        'Add To Cart...',
                        style: TextStyle(color: Colors.black, fontSize: 18),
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
