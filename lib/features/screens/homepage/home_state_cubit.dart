import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:untitled/features/model/artical_model.dart';

part 'home_state_state.dart';

class HomeStateCubit extends Cubit<HomeStateState> {
  HomeStateCubit() : super(HomeInitial());

  final dio=Dio();
    Future<void>getHeadLineData()async{
      try {
        emit(HomeLoading());
        final Response response = await dio.get(
            'https://newsapi.org/v2/everything',
            queryParameters: {
              'q': 'everything',
              'apikey': "d2ef1aaa15ce40d28d819201d76a24f4"
            });
        final articles=response.data['articles'] as List;
        print(articles);
        final data=articles.map((art)=>ArticalModel.fromJson(art),).toList();
        print(data);
        emit(HomeSucess(data ));
      }on DioException
      catch(e){
          print(e.message??"there is an error");
          emit(HomeFailure(e.message??""));


      }catch(e){
        print(e.toString()??"there is an error");
        emit(HomeFailure(e.toString()??""));
      }


    }
  Future<void>searchData({required String query})async{
    try {
      emit(HomeLoading());
      final Response response = await dio.get(
          'https://newsapi.org/v2/everything',
          queryParameters: {
            'q': query,
            'apikey': "d2ef1aaa15ce40d28d819201d76a24f4"
          });
      final articles=response.data['articles'] as List;
      print(articles);
      final data=articles.map((art)=>ArticalModel.fromJson(art),).toList();
      print(data);
      emit(HomeSucess(data ));
    }on DioException
    catch(e){
      print(e.message??"there is an error");
      emit(HomeFailure(e.message??""));


    }catch(e){
      print(e.toString()??"there is an error");
      emit(HomeFailure(e.toString()??""));
    }


  }

 }
