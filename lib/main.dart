import 'package:flutter/material.dart';
import 'package:stopwatch/page2.dart';

void main() => runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  home: home(),
));

class home extends StatelessWidget {
  const home({ Key? key }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSIaaXy_y1tdkQKA3W7xpHhhRrVXjxb5gnbvw&s'),
            fit: BoxFit.cover
            )
        ),
        child: Stack(
          alignment: Alignment.center,
          children: <Widget>[
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.shortestSide,
              padding: EdgeInsets.all(20.0),
              alignment: Alignment.center,
              child: Card(
                
                color: Colors.grey[200],
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[
                      CircleAvatar(
                        radius: 100.0,
                        backgroundImage: AssetImage('images/Photo-Nametag.jpg'),
                      ),
                      Text("Muhammad Dzakir Jaelani", textAlign: TextAlign.center, style: TextStyle(fontSize: 18, color: Colors.black),),
                      Text("Seorang Siswa Wikrama", textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: Colors.black),),
                      TextButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Page2()));
                      }, child: Text("See More"))
                    ],
                  ),
                ),
              ),
            )
          ],
        ),

        
      )
    );
  }
}