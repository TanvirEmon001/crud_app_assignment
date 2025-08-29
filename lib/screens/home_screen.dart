import 'dart:convert';

import 'package:assignment3_crud/model/product_model.dart';
import 'package:assignment3_crud/screens/add_products_screen.dart';
import 'package:assignment3_crud/screens/product_update_screen.dart';
import 'package:assignment3_crud/utils/urls.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../widgets/product_item_list_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen> {

  // create product list for dynamically showing data into listview
  final List<ProductModel> _productList = [];
  bool _getProductInProgress = false;

  @override
  void initState() {
    super.initState();
    _getProductList(); // initialize _getProductList() function while this page is start.
  }

  Future<void> _getProductList() async {
    _productList.clear();
    _getProductInProgress = true;
    setState(() {});

    Uri uri = Uri.parse(Urls.getProductUrl);
    Response response = await get(uri);

    debugPrint(response.statusCode.toString());
    debugPrint(
      response.body,
    ); // debugPrint only works on debug mode. This is the best use of print, because if you use only print
    // it will also print into console which create vulnerability.

    if (response.statusCode == 200) {
      final decodedJson = jsonDecode(response.body);

      for (Map<String, dynamic> productJson in decodedJson['data']) {
        ProductModel productModel = ProductModel.fromJson(productJson);
        _productList.add(productModel);
      }
    }

    _getProductInProgress = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // when user click FAB(Floating Action Button) button, this button will navigate to add new product screen
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddProductsScreen()),
          );
          _getProductList();
        },
        child: Icon(Icons.add, size: 40),
      ),
      // app bar start
      appBar: AppBar(
        title: Text(
          "Product Homepage",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(onPressed: (){
            _getProductList();
          }, icon: Icon(Icons.refresh, size: 40,))
        ],
      ),
      body: Visibility(
        visible: _getProductInProgress == false,
        replacement: Center(child: CircularProgressIndicator()),
        child: ListView.separated(
          itemCount: _productList.length,
          padding: EdgeInsets.only(top: 5, bottom: 5),
          itemBuilder: (context, index) {
            return ProductItemListView(
              product: _productList[index],
              refreshProductList: () {
                _getProductList();
              },
            );
          },
          separatorBuilder: (context, index) => const Divider(thickness: 1),
        ),
      ),
    );
  }
}
