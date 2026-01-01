import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/features/model/artical_model.dart';

import '../../widgets/news_item.dart';
import '../newsdetails/news_details.dart';
import '../research/research_result.dart';
import '../searchpage/searchpage.dart';
import 'home_state_cubit.dart';

class HomePage extends StatelessWidget {
  // List<String> newsImage = [
  //   "assets/images/news1.png",
  //   "assets/images/a2.png",
  //   "assets/images/a3.png",
  //   "assets/images/a4.png",
  //   "assets/images/news1.png", "assets/images/a3.png",
  //   "assets/images/a4.png",
  //   "assets/images/news1.png",
  // ];
  // List<String> newsWriter = [
  //   "Hamdy Abdo",
  //   "Ahmed Shabana",
  //   "AbdelRahmn",
  //   "Mostaf Edress",
  //   "Mostaf Shoukry","AbdelRahmn",
  //   "Mostaf Edress",
  //   "Mostaf Shoukry",
  // ];
  // List<String> newsreport = [
  //   "Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power",
  //   "Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power",
  //   "Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power",
  //   "Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power",
  //   "Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power", "Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power",
  //   "Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power",
  //   "Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power",
  // ];
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create: (context) => HomeStateCubit()..getHeadLineData(),
  child: Scaffold(
      backgroundColor: Color(0xffFAF9F9),
      appBar: AppBar(
        elevation: 0,

        scrolledUnderElevation: 0,
        backgroundColor: Color(0xffFAF9F9),
        leading: Center(
          child: CircleAvatar(
            backgroundColor: Colors.white,
            radius: 20,
            child: Icon(Icons.menu_sharp, color: Colors.black),
          ),
        ),
        actions: [
          CircleAvatar(
            backgroundColor: Colors.white,
            radius: 18,
            child: Center(
              child: IconButton(onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Searchpage(),));
              }, icon: Icon(Icons.search, color: Colors.black,),),
            ),
          ),
          SizedBox(width: 10),
          CircleAvatar(
            backgroundColor: Colors.white,
            radius: 18,
            child: Icon(
              Icons.notifications_none_outlined,
              color: Colors.black,
              size: 20,
            ),
          ),
          SizedBox(width: 10),
        ],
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
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Breaking News",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "Show More",
                style: TextStyle(
                  color: Color(0xff2C57F0),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              //#2C57F0
            ],
          ),
          SizedBox(height: 5),
          ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.network(state.model[0].urlImage??"")),
          SizedBox(height: 5),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisSize: MainAxisSize.min,

              spacing: 15,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) =>ResearchResult(searchQuery: 'all',) ,));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xffFFA500),
                  ),
                  child: Text("All", style: TextStyle(color: Colors.black)),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) =>ResearchResult(searchQuery: 'politic',) ,));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                  ),
                  child: Text(
                    "Politic",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) =>ResearchResult(searchQuery: 'sport',) ,));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                  ),
                  child: Text("Sport", style: TextStyle(color: Colors.black)),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) =>ResearchResult(searchQuery: 'education',) ,));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                  ),
                  child: Text(
                    "Education",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) =>ResearchResult(searchQuery: 'health',) ,));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                  ),
                  child: Text(
                    "Health",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "News For You",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "Show More",
                style: TextStyle(
                  color: Color(0xff2C57F0),
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
              //#2C57F0
            ],
          ),

          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: ListView.builder(
                scrollDirection: Axis.vertical,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: state.model.length-1,
                itemBuilder: (context, index) =>  GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) => NewsDetails(model: state.model[index+1],),
                      ),
                    );
                  },
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                  child: Image.network(state.model[index+1].urlImage??"", width: 148, height: 91)),
                      SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              state.model[index+1].author??"",
                              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                            ),
                            SizedBox(height: 5),
                            Text(
                              state.model[index+1].description??"",
                              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 5),

                            Align(
                              alignment: AlignmentGeometry.bottomRight,
                              child: Text(
                                "June 13,2024",
                                style: TextStyle(
                                  color: Color(0xffD2B0B0),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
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

