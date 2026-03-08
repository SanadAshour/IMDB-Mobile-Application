

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:imdb/models/movie.dart';
import 'package:imdb/screens/movie_details.dart';
import 'package:imdb/widgets/header_section.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Movie> movies = [];
  bool isLoading = true;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

@override
  void initState() {
    // TODO: implement initState
    getMovies();
    super.initState();
    
  }


  @override
  Widget build(BuildContext context) {
    Dio;
    return Scaffold(
      key: scaffoldKey,
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.grey
              ),
              child: Row(
                children: [
                  Text("IMDB"),
                ],
              )),

              ListTile(
                leading: Icon(Icons.settings),
                title: Text("Settings"),
                onTap: () {
                  Navigator.pop(context);
                },
              ),

              ListTile(
                leading: Icon(Icons.person),
                title: Text("Profile"),
                subtitle: Text("View Your Profile"),
                onTap: () {
                  Navigator.pop(context);
                },
              ),

              Spacer(),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("Log Out",style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),)
                ),
              ),

              SizedBox(height: 12)
          ],
        ),
      ),
      appBar: AppBar(
        leading: IconButton(onPressed:() {
          scaffoldKey.currentState!.openDrawer();
        } , icon: Icon(Icons.menu)),
        title: Text("IMDB",style: TextStyle(fontWeight: FontWeight.bold),),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: (){
              showModalBottomSheet(
                context: context, 
                builder: (context) {
                  return Container(
                    height: 620,
                    width: double.infinity,
                    child: Center(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        }, 
                        child: Text("Close")),
                    ),
                    ); 
                },
                );
            } , 
            icon: Icon(Icons.notifications)),
          SizedBox(width: 12),
          Icon(Icons.shopping_cart,size: 24,color: Colors.black,),
          SizedBox(width: 12),
        ],
      ),

      body:
      isLoading 
      ? 
      Center(
        child: 
        LoadingAnimationWidget.stretchedDots(color: Colors.black, size: 40)
      )
      :
      RefreshIndicator(
        onRefresh: () async{
          getMovies();
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              HeaderSection(title: "New Showing"),
              SizedBox(
                height: 260,
                child: 
                ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: movies.length,
                  itemBuilder: (context, index) {
                    Movie movie = movies[index];
                    return InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> MovieDetails(movie: movie)));
                      },
                      child: Container(
                      width: 120,
                      margin: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(movie.primaryImage?.url ?? "", fit: BoxFit.fill,width: 120),
                            ),
                          ),
                          Text(
                            movie.primaryTitle ?? 'no title',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,),
                          Row(
                            children: [
                              Icon(Icons.star,color: Colors.amber,),
                              Text("${movie.rating?.aggregateRating}/10 IMDB", style: TextStyle(color: Colors.red),),
                            ],
                          ),
          
                          
                          
                        ],
                      ),
                      
                    )
                    );
                    
                  },
                ),
              ),
          
              HeaderSection(title: "Popular"),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: movies.length,
                itemBuilder: (context,index) {
                  Movie movie = movies[index];
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Image.network(movie.primaryImage?.url ?? "", width: 100, height: 130,fit: BoxFit.fill,),
                            SizedBox(width: 12,),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(movie.primaryTitle ?? "", style: TextStyle(fontWeight: FontWeight.bold),),
                                  Row(
                                    children: [
                                      Icon(Icons.star,color: Colors.amber,),
                                      Text("${movie.rating?.aggregateRating}/10 IMDB", style: TextStyle(color: Colors.red),),
                                    ],
                                  ),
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
                                   
                                ],
                              ),
                            )
                          ],
                        ),
                        Divider()
                      ],
                    ),
                  );
                })
            ],
          ),
        ),
      ),
      
      
      
    );
  }


  getMovies() async {
    isLoading = true;
    setState(() {
      
    });
    String url = "https://api.imdbapi.dev/titles";
    Dio dio = Dio();
    var response = await dio.get(url);
    var list = response.data["titles"] as List;
    list.forEach((json){
      movies.add(Movie.fromJson(json));
    });
    isLoading = false;
    setState(() {
      
    });
  }
}