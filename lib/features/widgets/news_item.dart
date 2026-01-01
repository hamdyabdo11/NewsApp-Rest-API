import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class NewsItem extends StatelessWidget {
  const NewsItem({
    super.key,
    required this.newsImage,
    required this.newsWriter,
    required this.newsreport,
  });
  final String newsImage;
  final String newsWriter;
  final String newsreport;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(newsImage, width: 148, height: 91),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    newsWriter,
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                  ),
                  SizedBox(height: 10),
                  Text(
                    newsreport,
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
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
      ],
    );
  }
}
