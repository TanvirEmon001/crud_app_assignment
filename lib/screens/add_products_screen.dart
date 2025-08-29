import 'dart:convert';

import 'package:assignment3_crud/utils/urls.dart';
import 'package:assignment3_crud/widgets/snackbar_message.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class AddProductsScreen extends StatefulWidget {
  const AddProductsScreen({super.key});

  @override
  State<AddProductsScreen> createState() => _AddProductsScreenState();
}

class _AddProductsScreenState extends State<AddProductsScreen> {
  // product progress indicator
  bool _addProductProgress = false;

  // make a global key for form. so that you can validate all the field via one key!
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // every input field must have every different TextEditingController
  final TextEditingController _productNameController = TextEditingController();
  final TextEditingController _productCodeController = TextEditingController();
  final TextEditingController _productQtyController = TextEditingController();
  final TextEditingController _productPriceController = TextEditingController();
  final TextEditingController _productImgUrlController = TextEditingController();
  //-----------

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
          "Add Products",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              spacing: 8,
              children: [
                TextFormField(
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.text,
                  controller: _productNameController,
                  decoration: InputDecoration(
                    labelText: "Product Name",
                    hintText: "Enter product name",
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
                  controller: _productCodeController,
                  decoration: InputDecoration(
                    labelText: "Product Code",
                    hintText: "Enter product code",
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
                  controller: _productQtyController,
                  decoration: InputDecoration(
                    labelText: "Quantity",
                    hintText: "Enter product qty",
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
                  controller: _productPriceController,
                  decoration: InputDecoration(
                    labelText: "Unit Price",
                    hintText: "Enter product price",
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
                  controller: _productImgUrlController,
                  decoration: InputDecoration(
                    labelText: "Product Image",
                    hintText: "Enter product url",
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
                    visible: _addProductProgress == false,
                    replacement: Center(
                      child: CircularProgressIndicator(),
                    ),
                    child: ElevatedButton(
                      onPressed: () => _addProductButtonOnTap(),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 5,
                      ),
                      child: Text(
                        "Insert Product",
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

  Future<void> _addProductButtonOnTap() async {
    if (_formKey.currentState!.validate() == false) {
      return;
    }

    // when user click the button product in progress will begin here so make it true and call set state
    _addProductProgress = true;
    setState(() {});

    Uri uri = Uri.parse(Urls.createProductUrl);

    //total price
    int totalPrice = int.parse(_productQtyController.text.trim()) * int.parse(_productPriceController.text.trim());


    // make a request body for product
    Map<String,dynamic> requestBody = {
      "ProductName": _productNameController.text.trim(),
      "ProductCode": int.parse(_productCodeController.text.trim()),
      "Img": _productImgUrlController.text.trim(),
      "Qty": int.parse(_productQtyController.text.trim()),
      "UnitPrice": int.parse(_productPriceController.text.trim()),
      "TotalPrice": totalPrice,
    };

    // now make a response and this will be a asynchronous operation
    Response response = await post(
      // There are 3 things you have to pass: 1. uri(Your api url), 2. header and 3. body (you have to encode the body to json)
      uri,
      headers: {
        'Content-Type': 'application/json'
      },
      body: jsonEncode(requestBody),
    );

    // print the status code
    print(response.statusCode);
    print(response.body);//this will print your all data which you send to server

    // now compare the status code, if everything is okay then clear the all text fields
    if (response.statusCode == 200){
      // now the question is why only 200??
      // because this is the standard response for successful HTTP requests, so that's why we compare 200
      final decodedJson = jsonDecode(response.body);
      if (decodedJson['status'] == 'success'){
        _clearFormField();
        showSnackBarMessage(context, "Product created Successfully");
      } else {
        String errorMessage = decodedJson['data'];

        showSnackBarMessage(context, errorMessage);
      }
    }

    // now set it to false
    _addProductProgress = false;
    setState(() {});

  }

  void _clearFormField(){
    _productCodeController.clear();
    _productNameController.clear();
    _productQtyController.clear();
    _productPriceController.clear();
    _productImgUrlController.clear();
  }

  @override
  void dispose() {
    // ensure that all the controller are disposed
    _productCodeController.dispose();
    _productNameController.dispose();
    _productQtyController.dispose();
    _productPriceController.dispose();
    _productImgUrlController.dispose();
    super.dispose();
  }
}
