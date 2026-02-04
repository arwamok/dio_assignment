import 'package:flutter/material.dart';
import 'package:flutter_winter_dio/network/api_result.dart';
import 'package:flutter_winter_dio/network/api_services.dart';
import 'package:flutter_winter_dio/widgets/product_view.dart';
import 'model/product.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FutureBuilder<ApiResult<ProductsResponse>>(
          future: ApiServices.instance.fetchProducts(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (!snapshot.hasData) {
              return const Center(child: Text('No data'));
            }
            final result = snapshot.data!;
            if (result is Success<ProductsResponse>) {
              return ProductView(products: result.data!.products);
            }
            if (result is Failure<ProductsResponse>) {
              return Center(
                child: Text(result.error?.message ?? 'Something went wrong'),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
