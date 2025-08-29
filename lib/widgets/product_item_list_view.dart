import 'package:assignment3_crud/model/product_model.dart';
import 'package:assignment3_crud/utils/urls.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../screens/product_update_screen.dart';

class ProductItemListView extends StatefulWidget {
  final ProductModel product;
  final VoidCallback refreshProductList;

  const ProductItemListView({
    super.key,
    required this.product,
    required this.refreshProductList,
  });

  @override
  State<StatefulWidget> createState() {
    return _ProductItemListViewState();
  }
}

class _ProductItemListViewState extends State<ProductItemListView> {
  bool _deleteInProgress = false;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(
        width: 30,
        widget.product.image,
        errorBuilder: (_, __, ___) {
          return Icon(Icons.error_outline, size: 30);
        },
      ),
      title: Text(widget.product.name),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Code: ${widget.product.code.toString()}"),
          Row(
            spacing: 16,
            children: [
              Expanded(
                child: Text("Quantity: ${widget.product.quantity.toString()}"),
              ),
              Expanded(
                child: Text("Price: ${widget.product.unitPrice.toString()}"),
              ),
            ],
          ),
        ],
      ),
      trailing: Visibility(
        visible: _deleteInProgress == false,
        replacement: Center(child: CircularProgressIndicator()),
        child: PopupMenuButton<MenuOptions>(
          itemBuilder: (context) {
            return [
              PopupMenuItem(value: MenuOptions.update, child: Text("Update")),
              PopupMenuItem(value: MenuOptions.delete, child: Text("Delete")),
            ];
          },
          onSelected: (MenuOptions selectedOption) async {
            if (selectedOption == MenuOptions.update) {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ProductUpdateScreen(productModel: widget.product),
                ),
              );
              widget.refreshProductList();
            } else {
              _deleteProductItem();
            }
          },
        ),
      ),
    );
  }

  Future<void> _deleteProductItem() async {
    _deleteInProgress = true;
    setState(() {});

    Uri uri = Uri.parse(Urls.deleteProductsUrl(widget.product.id));
    Response response = await get(uri);

    debugPrint(response.statusCode.toString());
    debugPrint(response.body);

    if (response.statusCode == 200) {
      widget.refreshProductList();
    }
    _deleteInProgress = false;
    setState(() {});
  }
}

enum MenuOptions { update, delete }
