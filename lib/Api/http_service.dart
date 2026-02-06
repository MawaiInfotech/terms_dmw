import 'package:dio/dio.dart';
import 'package:terms_hppl/Api/url_endpoints.dart';

class HttpService{
  late Dio _dio;

  //final baseUrl ="http://45.64.8.42:8080/TermsPgSql/";
//  final baseUrl ="http://103.205.65.113:8082/TERMSHPPL/";
//  final baseUrl ="http://192.168.1.54:51/api/";
  final baseUrl ="http://103.66.206.119:89/api/";

  HttpService() {
    _dio = Dio(
        BaseOptions(
          baseUrl: baseUrl,
          headers: { "Accept": "application/json",
            "Content-Type": "application/json",
            "Authorization": "Basic bW9iaWxlLWFuZHJvaWQ6c2VjcmV0"
          },
          responseType: ResponseType.json,
          receiveTimeout: const Duration(seconds: 300),
          connectTimeout: const Duration(seconds: 500),
          followRedirects: false,
          receiveDataWhenStatusError: true,

        )
    );
    //initializeInterceptor();
  }

  /// COMPANY NAME
  Future<Response> getCompanyName() async {
    Response response;
    try {
      response =
      await _dio.post(baseUrl + UrlEndPoints.COMPANYNAME, options:
      Options(headers: { "Accept": "application/json",
        "Content-Type": "application/json",
      }),
      );
    } on DioError catch (e) {
      if (e.response?.statusCode != 200) {
        print("User Type Call Getting error Code of ${e.response?.statusCode}");
      }
      print(e.message);
      throw Exception(e.message);
    }
    return response;
  }


  /// USER DETAIL
  Future<Response> getUserDetail(String userName) async {
    Response response;
    try {
      response =
      await _dio.post(baseUrl + UrlEndPoints.USERDETAIL,
        data: {
        'userName':userName,
        },
        options:
      Options(headers: { "Accept": "application/json",
        "Content-Type": "application/json",
      }),
      );
    } on DioError catch (e) {
      if (e.response?.statusCode != 200) {
        print("User Type Call Getting error Code of ${e.response?.statusCode}");
      }
      print(e.message);
      throw Exception(e.message);
    }
    return response;
  }

  /// UNIT LIST
  Future<Response> getUnitList(String userId) async {
    Response response;
    try {
      response =
      await _dio.post(baseUrl + UrlEndPoints.UNITLIST,
        data: {'userId':userId,
        },
        options:
      Options(headers: { "Accept": "application/json",
        "Content-Type": "application/json",
      }),
      );
    } on DioError catch (e) {
      if (e.response?.statusCode != 200) {
        print("User Type Call Getting error Code of ${e.response?.statusCode}");
      }
    //   print(e.message);
      throw Exception(e.message);
    }
    return response;
  }

  /// LoginCall
  Future<Response> getLoginCall(String unitCd, String userId,String userName, String userPass) async {
    Response response;
    try {
      response =
      await _dio.post(baseUrl + UrlEndPoints.LOGINCALL,
        data: {
        'unit_cd':unitCd,
        'userId':userId,
        'userName':userName,
        'userPass':userPass,
        },

        options:
      Options(

          headers: { "Accept": "application/json",
        "Content-Type": "application/json",
      }),
      );
      print(response);
    } on DioError catch (e) {
      if (e.response?.statusCode != 200) {
        print("LOGIN Call Getting error Code of ${e.response?.statusCode}");
      }
      print(e.message);
      throw Exception(e.message);
    }
    return response;
  }

  /// Category List
  Future<Response> getCategoryList(String empCd,String unitCd ) async {
    Response response;
    try {
      response = await _dio.post("$baseUrl${UrlEndPoints.GETCATEGORYLIST}/$empCd/$unitCd", options:
      Options(headers:
      {
        "Accept": "application/json",
        "Content-Type": "application/json",
      }),
      );
     //  print(response);
    } on DioError catch (e) {
      if (e.response?.statusCode == 200) {
        print("CATEGORY CALL Getting Error code ${e.response?.statusCode}");
      }
      throw Exception(e.message);
    }
    return response;
  }

  /// Category List Purchase Order
  Future<Response>  getCategoryListDetails(int amdNo,String docType, String empCd, String unitCd ) async {
    Response response;
    // print(amd_no);
    // print(doc_type);
    // print(emp_cd);
    try {
      response =
      await _dio.post(baseUrl + UrlEndPoints.GETCATEGORYLIST1,
        data: {
        'amd_no': amdNo,
        'doc_type': docType,
        'emp_cd': empCd,
        'unit_cd': unitCd,
        },

        options:
      Options(headers: { "Accept": "application/json",
        "Content-Type": "application/json",
      }),
      );
     // print(response);
    } on DioError catch (e) {
      if (e.response?.statusCode == 200) {
        print("PURCHASE ORDER CALL Getting Error code ${e.response?.statusCode}");
      }
      print(e.message);
      throw Exception(e.message);
    }

    return response;
  }

  /// View Tab
  Future<Response> getViewTabDetails(int doc_amd_no,String doc_number) async {
    Response response;
    // print(doc_number);
    // print(doc_amd_no.toString());
    try {
      response =
      await _dio.post(baseUrl + UrlEndPoints.GETCATEGORYLISTDETAILS,
        data: {
        'doc_amd_no': doc_amd_no,
        'doc_number': doc_number,
        },

        options:
      Options(headers: { "Accept": "application/json",
        "Content-Type": "application/json",
      }),
      );
    } on DioError catch (e) {
      if (e.response?.statusCode == 200) {
        print("VIEW TAB CALL Getting Error code ${e.response?.statusCode}");
      }
      print(e.message);
      throw Exception(e.message);
    }

    return response;
  }


  /// Approve and revert
  Future<Response> getApproveandRevert(int amdNO,String appDt, String appStage,
      String area,String compCode,String docType,String poNo,String remark,String unitCode
      ) async {
    Response response;
    // print("Amd No - $amdNO");
    // print("app Date - $appDt");
    // print("stage - $appStage");
    // print("area - $area");
    // print("company code - $compCode");
    // print("doc type - $docType");
    // print("po no - $poNo");
    // print("remark - $remark");
    // print("unit code - $unitCode");
    try {
      print("anurag pandey");
      response =
      await _dio.post(baseUrl + UrlEndPoints.GETAPPROVAL,
        data: {
          'amdNO': amdNO,
          'appDt': appDt,
          'appStage': appStage,
          'area': area,
          'comp_code': compCode,
          'doc_type': docType,
          'poNo': poNo,
          'remark': remark,
          'unit_code': unitCode,
        },

        options:
        Options(headers: { "Accept": "application/json",
          "Content-Type": "application/json",
        }),

      );
    } on DioError catch (e) {
      if (e.response?.statusCode == 200) {

        print("APPROVE AND REVERT CALL Getting Error code ${e.response?.statusCode}");
      }

      throw Exception(e.message);
    }

    return response;
  }


  /// STOCK GRAPH
  Future<Response> getStockGraphView() async {
    Response response;

    try {
      response =
      await _dio.get(baseUrl + UrlEndPoints.GETSTOCKGRAPHVIEW,
        options:
        Options(headers: { "Accept": "application/json",
          "Content-Type": "application/json",
        }),
      );
    } on DioError catch (e) {
      if (e.response?.statusCode == 200) {
        print("STOCK GRAPH CALL Getting Error code ${e.response?.statusCode}");
      }
      print(e.message);
      throw Exception(e.message);
    }
    return response;
  }

}