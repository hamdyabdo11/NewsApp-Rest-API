import 'package:flutter/material.dart';
import 'package:untitled/features/model/artical_model.dart';

class NewsDetails extends StatelessWidget {
  const NewsDetails({super.key,required this.model});
  final ArticalModel model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFAF9F9),
      appBar: AppBar(
        actionsPadding: EdgeInsets.symmetric(horizontal: 10),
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
          "News Detail",
          style: TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        actions: [
          CircleAvatar(
            radius: 20,
            child: Icon(Icons.bookmark_border_outlined, color: Colors.black),
            backgroundColor: Colors.white,
          ),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            children: [
            Image.network(model.urlImage??"",width:372 ,height: 194,),
            ListTile(
              titleAlignment:ListTileTitleAlignment.threeLine,
              contentPadding:EdgeInsets.symmetric(horizontal: 10) ,
              title: Text(
                "${model.author??""}",
            style: TextStyle(
              color: Colors.black,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
            trailing: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              // crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              spacing: 5,
              children: [
                Icon(Icons.favorite_outline,color: Colors.black,),
                Text(
                  "204",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
              subtitle: Text(
                "${model.publishedAt??""}",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          ,
          Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 30,
            children: [
              Text(
                "${model.title??""}",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 15,
                children: [
                  Text(
                    "${model.description??""}",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 10.26,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    "${model.content??""}",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 10.26,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  // Text("Underscoring the importance of offline to showcase “the superior quality  of Xiaomi smart TVs, and compare it with other marginal, fragmented  players,” the spokesperson reiterated that Xiaomi will continue to  strengthen its offline business across all categories, smart TVs  included, giving the best experience and choices across channels to its  customers.",
                  //   style: TextStyle(
                  //     color: Colors.black,
                  //     fontSize: 10.26,
                  //     fontWeight: FontWeight.w500,
                  //   ),
                  // ),
                ],
              )
        
            ],
          )
        
          ],
        
          ),
        ),
      ),
    );
  }
}
