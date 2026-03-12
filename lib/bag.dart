import 'package:flutter/material.dart';
import 'package:nikepro/Delivery.dart';
import 'package:provider/provider.dart';
import 'bagprovider.dart';
import 'maindash.dart';

class BagPage extends StatelessWidget {
  BagPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bagProvider = context.watch<BagProvider>();
    final bag = bagProvider.bagItems;

    double subtotal = 0;
    for (var item in bag) {
      String priceStr = item["price"] ?? "₹ 0.00";
      priceStr = priceStr.replaceAll('₹', '').replaceAll(',', '').trim();
      double price = double.tryParse(priceStr) ?? 0;
      int quantity = item["quantity"] ?? 1;
      subtotal += price * quantity;
    }
    double shipping = 125.00;
    double total = subtotal + shipping;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Bag',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: bag.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 200),
            Icon(
              Icons.shopping_basket_outlined,
              size: 120,
              color: Colors.grey[400],
            ),
            SizedBox(height: 24),
            Text(
              'Your bag is empty',
              style: TextStyle(
                color: Colors.black,
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12),
            Text(
              "When you add products, they'll appear\nhere",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 16,
              ),
            ),
            SizedBox(height: 200),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (BuildContext context) {
                      return DashboardPage();
                    }));
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: EdgeInsets.symmetric(
                    horizontal: 48,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  minimumSize: Size(350, 55)),
              child: Text(
                'Shop Now',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: bag.length,
              itemBuilder: (context, index) {
                final item = bag[index];
                return Container(
                  margin: EdgeInsets.only(bottom: 24),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: item["image"] != null
                            ? ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            item["image"]!,
                            fit: BoxFit.cover,
                          ),
                        )
                            : Icon(Icons.image,
                            size: 50, color: Colors.grey),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    item["name"] ?? "Unknown Item",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(
                                    Icons.delete_outline,
                                    color: Colors.grey[600],
                                    size: 24,
                                  ),
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return AlertDialog(
                                          title: Text('Remove Item'),
                                          content: Text(
                                              'Are you sure you want to remove this item from your bag?'),
                                          actions: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.of(context)
                                                    .pop();
                                              },
                                              child: Text('Cancel'),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                bagProvider
                                                    .removeFromBag(item);
                                                Navigator.of(context)
                                                    .pop();
                                                ScaffoldMessenger.of(
                                                    context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                        'Item removed from bag'),
                                                    duration: Duration(
                                                        seconds: 2),
                                                    backgroundColor:
                                                    Colors.black,
                                                  ),
                                                );
                                              },
                                              child: Text(
                                                'Remove',
                                                style: TextStyle(
                                                    color: Colors.red),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                  padding: EdgeInsets.zero,
                                  constraints: BoxConstraints(),
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            Text(
                              item["type"] ?? "Men's Shoes",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              item["color"] ?? "White/White/Sail/Black",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Size: ${item["size"] ?? '-'}",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                            SizedBox(height: 12),
                            Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 4),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.grey[300]!),
                                    borderRadius:
                                    BorderRadius.circular(4),
                                  ),
                                  child: DropdownButton<int>(
                                    value: item["quantity"] ?? 1,
                                    underline: SizedBox(),
                                    items: List.generate(
                                      10,
                                          (i) => DropdownMenuItem(
                                        value: i + 1,
                                        child: Text("Qty ${i + 1}"),
                                      ),
                                    ),
                                    onChanged: (value) {
                                      if (value != null) {
                                        bagProvider.updateQuantity(
                                            item, value);
                                      }
                                    },
                                  ),
                                ),
                                Text(
                                  "MRP : ${item["price"] ?? '₹ 0.00'}",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Divider(color: Colors.grey[300], thickness: 1, height: 1),
          Container(
            padding: EdgeInsets.all(24),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Subtotal",
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                    Text(
                      "₹ ${subtotal.toStringAsFixed(2)}",
                      style:
                      TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Shipping",
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                    Text(
                      "₹ ${shipping.toStringAsFixed(2)}",
                      style:
                      TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  "Incl. of all taxes",
                  style:
                  TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                Text(
                  "(Also includes all applicable duties)",
                  style:
                  TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Estimated Total",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      "₹ ${total.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
                  return DeliveryPage();
                }));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: Size(double.infinity, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
              child: Text(
                "Checkout",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}