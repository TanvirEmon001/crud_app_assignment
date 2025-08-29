import 'dart:convert';

import 'package:assignment3_crud/model/product_model.dart';
import 'package:assignment3_crud/utils/urls.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../widgets/snackbar_message.dart';

class ProductUpdateScreen extends StatefulWidget {
  final ProductModel productModel;
  const ProductUpdateScreen({super.key, required this.productModel});

  @override
  State<ProductUpdateScreen> createState() => _ProductUpdateScreenState();
}

class _ProductUpdateScreenState extends State<ProductUpdateScreen> {



  bool _updateProductInProgress = false;
  // make a global key for form. so that you can validate all the field via one key!
  final GlobalKey<FormState> _updatedFormKey = GlobalKey<FormState>();

  // every input field must have every different TextEditingController
  final TextEditingController _updateNameController = TextEditingController();
  final TextEditingController _updateCodeController = TextEditingController();
  final TextEditingController _updateQtyController = TextEditingController();
  final TextEditingController _updatePriceController = TextEditingController();
  final TextEditingController _updateImgUrlController = TextEditingController();
  //-----------

  @override
  void initState() {
    super.initState();

    _updateNameController.text = widget.productModel.name ?? '';
    _updateCodeController.text = widget.productModel.code.toString() ?? '';
    _updateQtyController.text = widget.productModel.quantity.toString() ?? '';
    _updatePriceController.text = widget.productModel.unitPrice.toString() ?? '';
    _updateImgUrlController.text = widget.productModel.image ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        title: Text(
          "Update Products",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _updatedFormKey,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              spacing: 8,
              children: [
                TextFormField(
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.text,
                  controller: _updateNameController,
                  decoration: InputDecoration(
                    //hintText: widget.productModel.name,
                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black),
                    ),
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return "Please enter product name";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.number,
                  controller: _updateCodeController,
                  decoration: InputDecoration(
                    //hintText: "Code: ${widget.productModel.code}",
                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black),
                    ),
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return "Please enter product code";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.number,
                  controller: _updateQtyController,
                  decoration: InputDecoration(
                    //hintText: "Quantity: ${widget.productModel.quantity}",
                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black),
                    ),
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return "Please enter product qty";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.number,
                  controller: _updatePriceController,
                  decoration: InputDecoration(
                    //hintText: "Price: ${widget.productModel.unitPrice}",
                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black),
                    ),
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return "Please enter product price";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  keyboardType: TextInputType.text,
                  controller: _updateImgUrlController,
                  decoration: InputDecoration(
                    //hintText: widget.productModel.image,
                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black),
                    ),
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return "Please enter product url";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                SizedBox(
                  width: 200,
                  height: 50,
                  child: Visibility(
                    visible: _updateProductInProgress == false,
                    replacement: Center(
                      child: CircularProgressIndicator(),
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        _updateProduct();
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 5,
                      ),
                      child: Text(
                        "Update Product",
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  Future<void> _updateProduct() async {

    if (_updatedFormKey.currentState!.validate() == false){
      return;
    }

    _updateProductInProgress = true;
    setState(() {});


    try{
      //
      Uri uri = Uri.parse("http://35.73.30.144:2008/api/v1/UpdateProduct/${widget.productModel.id}");

      int totalPrice = int.parse(_updatePriceController.text.trim()) * int.parse(_updateQtyController.text.trim());
      // make a request body for updated product
      Map<String,dynamic> updateRequestBody = {
        "ProductName": _updateNameController.text.trim(),
        "ProductCode": int.parse(_updateCodeController.text.trim()),
        "Img": _updateImgUrlController.text.trim(),
        "Qty": int.parse(_updateQtyController.text.trim()),
        "UnitPrice": int.parse(_updatePriceController.text.trim()),
        "TotalPrice": totalPrice,
      };

      Response response = await post(
          uri,
          headers: {
            'Content-Type' : 'application/json'
          },
          body: jsonEncode(updateRequestBody)
      );

      debugPrint(response.statusCode.toString());
      debugPrint(response.body);

      if (response.statusCode == 200){
        _clearFormField();
        showSnackBarMessage(context, "Product update Successfully");
        Navigator.pop(context);

        setState(() {
          _updateProductInProgress = false;
        });
      }


      //
    } catch(e){
      print(e);
      showSnackBarMessage(context, "An error occurred: $e");
    }



  }

  void _clearFormField(){
    _updateNameController.clear();
    _updateCodeController.clear();
    _updateQtyController.clear();
    _updatePriceController.clear();
    _updateImgUrlController.clear();
  }
  @override
  void dispose() {
    // ensure that all the controller are disposed
    _updateNameController.dispose();
    _updateCodeController.dispose();
    _updateQtyController.dispose();
    _updatePriceController.dispose();
    _updateImgUrlController.dispose();
    super.dispose();
  }
}
