import 'package:dio/dio.dart';
import 'package:flutter_projects/core/networking/api_constant.dart';
import 'package:flutter_projects/core/networking/api_result.dart';
import 'package:flutter_projects/features/jobs/data/models/job_search_model.dart';

import '../../../../core/networking/api_error_handler.dart';

class JobRepo {
  final Dio _dio;

  JobRepo(this._dio);

  Future<ApiResult<JobSearchResponse>> fetchJobs ({
    String? query,
    String? seniority,
    String? employmentType,
    String? country ,
    int page = 1,
}) async{
    try{
      final response = await _dio.get(
        ApiConstant.searchJobs,
        queryParameters: {
          if (query != null && query.isNotEmpty) ApiConstant.queryKeyword: query,
          if (seniority != null) ApiConstant.querySeniority: seniority,
          if (employmentType != null) ApiConstant.queryEmploymentType: employmentType,
          if (country != null) ApiConstant.queryCountry: country,
          ApiConstant.queryPage: page,
        },
      );
      return Success(
        JobSearchResponse.fromJson(response.data as Map<String,dynamic>)
      );

    }catch(e){
      final error = ApiErrorHandler.handle(e);
      return Failure(error.message, statusCode: error.status);
    }
  }
}