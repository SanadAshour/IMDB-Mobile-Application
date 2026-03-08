import 'package:flutter/material.dart';
import 'package:imdb/models/movie.dart';

class MovieDetails extends StatelessWidget {
  const MovieDetails({super.key, required this.movie});
  final Movie movie;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: 
      Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height/3,
            child: 
            Stack(
              children: [
                Image.network("${movie.primaryImage?.url}", height: MediaQuery.of(context).size.height / 3, width: double.infinity, fit: BoxFit.fill),

                Positioned(
                  child: Icon(Icons.play_circle_fill,color: Colors.white,size: 70),
                  left: 0,
                  right: 0,
                  bottom: 80,
                ),
                IconButton(
                  onPressed: (){
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back, color: Colors.white),),

                Positioned(
                  right: 0,
                  child: IconButton(
                    onPressed: (){
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.more_horiz, color: Colors.white),),
                ),

                Positioned(
                  child: Center(child: Text("Play Trailer",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),)),
                  left: 0,
                  right: 0,
                  bottom: 50,
                ),
                  
              ],
            ),
          ),

          Expanded(
            child: 
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: 
              Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(movie.primaryTitle ?? "",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),)),
                      Icon(Icons.bookmark_outline)
                    ],
                  ),
                  SizedBox(width: 12,),

                  Row(
                    children: [
                      Icon(Icons.star,color: Colors.amber,),
                      Text("${movie.rating?.aggregateRating}/10 IMDB"),
                      
                    ],
                  ), 
                  SizedBox(width: 12,),
                      SizedBox(
                             height: 35,
                             child: ListView.builder(
                               scrollDirection: Axis.horizontal,
                               itemCount: movie.genres.length,
                               itemBuilder: (context, index) {
                              return Container(
                                  decoration: BoxDecoration(color: Colors.grey, borderRadius: BorderRadius.circular(22)),
                                  margin: EdgeInsets.only(right: 8),
                                  padding: EdgeInsets.only(left: 10, right: 10),
                                  child: 
                                    Center(
                                      child: 
                                      Text(movie.genres[index],style: TextStyle(color: Colors.white),)));
                               } ),
                           ),  

                  Row(
                    children: [
                      Column(
                        children: [
                          
                        ],
                      )
                    ],
                  )    
                ],
              ),
            ),
          )
        
        ],
      ),
    );
  }
}