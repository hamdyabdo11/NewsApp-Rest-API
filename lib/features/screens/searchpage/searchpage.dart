import 'package:flutter/material.dart';
import '../research/research_result.dart';

class Searchpage extends StatelessWidget {
  const Searchpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 45,
                      decoration: BoxDecoration(
                        color: const Color(0xffF2F2F7),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: TextField(
                        textAlignVertical: TextAlignVertical.center,
                        decoration: const InputDecoration(
                          hintText: "Search",
                          prefixIcon: Icon(Icons.search, color: Colors.grey, size: 20),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                        onSubmitted: (value) {

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ResearchResult(searchQuery: value),
                              ),
                            );

                        },
                      ),
                    ),
                  ),
                   SizedBox(width: 10),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child:  Text(
                      "Cancel",
                      style: TextStyle(color: Color(0xff2C57F0), fontSize: 16),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}