import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../homepage/home_state_cubit.dart';
import '../newsdetails/news_details.dart';

class ResearchResult extends StatelessWidget {
  final String searchQuery;
  const ResearchResult({super.key,required this.searchQuery});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeStateCubit()..searchData(query:searchQuery ),
      child: Scaffold(
        backgroundColor: Color(0xffFAF9F9),
        appBar: AppBar(
          backgroundColor: Color(0xffFAF9F9),
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: Center(
            child: CircleAvatar(
              radius: 20,
              child: IconButton( color: Colors.black, onPressed: () {
                Navigator.pop(context);
              }, icon: Icon(Icons.arrow_back_ios_new_sharp,),),
              backgroundColor: Colors.white,
            ),
          ),
          title: Text(
            "Search Results",
            style: TextStyle(
              color: Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          centerTitle: true,

        ),
        body: BlocBuilder<HomeStateCubit, HomeStateState>(
  builder: (context, state) {

    if(state is HomeLoading){
      return Center(child: CircularProgressIndicator(),);
    }
    if(state is HomeFailure){
      return Center(child: Text(state.msg),);
    }
    if(state is HomeSucess){
      return ListView.builder(
        itemCount: state.model.length,
        itemBuilder: (BuildContext context, int index) =>  GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (context) => NewsDetails(model: state.model[index],),
              ),
            );
          },
          child: ListTile(
            horizontalTitleGap: 5,
            title: Text(
                state.model[index+1].description??"",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                height: 1.3,
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            trailing: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(state.model[index].urlImage??"")),
            subtitle: Row(
              children: [
                Text(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  state.model[index].author??"",
                  style: TextStyle(
                    color: Color(0xff6D6265),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(width: 8,),
                Expanded(
                  child: Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    state.model[index].publishedAt??"",
                    style: TextStyle(
                      color: Color(0xff6D6265),
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
            titleAlignment:ListTileTitleAlignment.top ,
          ),
        ),

      );
    }
    return SizedBox();


  },
),
      ),
    );
  }
}
