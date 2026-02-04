import 'package:dio/dio.dart';
import 'package:flutter_winter_dio/network/api_constants.dart';
import 'package:flutter_winter_dio/network/api_exception.dart';
import 'package:flutter_winter_dio/network/api_result.dart';
import 'package:flutter_winter_dio/network/dio_config.dart';

import '../model/product.dart';

class ApiServices {
  ApiServices._();

  static final ApiServices instance = ApiServices._();

  Future<ApiResult<ProductsResponse>> fetchProducts() async {
    try {
      Dio dio = DioConfig.getDio();
      Response response = await dio.get(ApiConstants.productsEndPoint);

      if (response.statusCode == 200) {
        return Success(ProductsResponse.fromJson(response.data));
      } else {
        return Failure(
          ApiException(
            message: 'Something went wrong, ${response.statusMessage}',
          ),
        );
      }
    } on DioException catch (e) {
      return Failure(handleError(e));
    } catch (e) {
      return Failure(ApiException(message: e.toString()));
    }
  }

}

/*
1- dartz  Either(left, right)
  Future<Either<Quotes, ApiException>> fetchQuotes()
  
2- abstract class ApiResult (success , failure) or sealed class or use freezed

3- Record ()
 */
