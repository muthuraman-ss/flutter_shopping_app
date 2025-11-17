import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopingapp/CartProvider.dart';
import 'package:shopingapp/global_variables.dart';

class Cartdetails extends StatelessWidget {
  const Cartdetails({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>().cart;
    return Scaffold(
      appBar: AppBar(title: Text('Cart'), centerTitle: true),
      body: ListView.builder(
        itemCount: cart.length,
        itemBuilder: (context, index) {
          final cartitems = cart[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(cartitems['imageUrl'] as String),
              radius: 30,
            ),
            trailing: IconButton(
              onPressed: () {
                showDialog(
                  barrierDismissible: false,
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text(
                        'Delete Product...',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      content: Text(
                        'Are you sure to delete this item from your Cart?',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            context.read<CartProvider>().deleteProduct(
                              cartitems,
                            );
                            Navigator.of(context).pop();
                          },
                          child: Text(
                            'Yes',
                            style: TextStyle(
                              color: Colors.red,
                              //backgroundColor: Colors.amber,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text(
                            'no',
                            style: TextStyle(
                              color: Colors.blue,

                              // backgroundColor: Colors.amber,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
              icon: const Icon(Icons.delete, color: Colors.red),
            ),
            title: Text(
              cartitems['title'].toString(),
              style: Theme.of(context).textTheme.titleSmall,
            ),
            subtitle: Text('Size: ${cartitems['sizes']}'),
          );
        },
      ),
    );
  }
}
