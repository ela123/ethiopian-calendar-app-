import 'package:flutter/material.dart';

import 'package:myapp/nav.dart';
class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    var height1 = MediaQuery.of(context).size.height;
    var width1 = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: _buildappbar(),
      body: Center(
        child: Stack(
          children: <Widget>[ Container(
          decoration: const BoxDecoration(
            color: Colors.transparent,
            image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage(
                'images/newyear.jpg',
              ),
            ),
          ),
          ),
          Container(
          height: height1,
          width: width1,
          decoration: BoxDecoration(
              color: const Color.fromARGB(255, 139, 7, 7),
              gradient: LinearGradient(
                  begin: FractionalOffset.topCenter,
                  end: FractionalOffset.bottomCenter,
                  colors: [
                    const Color.fromARGB(255, 41, 28, 28).withOpacity(0.6),
                    Colors.black.withOpacity(1.0),
                  ],
                  stops: const [
                    0.0,
                    2.0
                  ])),
        ),
      
      
      Container(
              child: Column(
                children: [
                   Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 10.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                
                                children: [
                                  ClipRRect(
                                    child: Image.asset('images/calc.png',
                                    height: height1 * 0.15,
                                    width:width1* 0.65,
                                    fit: BoxFit.fitHeight,),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      child: const Text('በዓላትን ልማስላት' , 
                                      style: TextStyle(
                                      fontSize: 15,
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'amharic'
                                      )
                                                        ),
                                  ),),
                                  ClipRRect(
                                    child: Image.asset('images/calc2.png',
                                    height: height1 * 0.15,
                                    width:width1* 0.65,
                                    fit: BoxFit.fitHeight,),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      child: const Text('ባህረ ሃሳብ ለመማር' , 
                                      style: TextStyle(
                                      fontSize: 15,
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'amharic'
                                      )
                                    ),
                                  ),),
                                  ClipRRect(
                                    child: Image.asset('images/calc3.png',
                                    height: height1 * 0.15,
                                    width:width1* 0.65,
                                    fit: BoxFit.fitHeight,),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      child: const Text('የልደት ቀኖትን ልማስላት' , 
                                      style: TextStyle(
                                      fontSize: 15,
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'amharic'
                                      )
                                                        ),
                                  ),),
                  
                                ],
                              )
                            
                          ],
                        ),
                      ),
                    ],
                  ),]
                  ),
            ),

              ]),
        ),
        bottomNavigationBar:             Container(
              child: Navbar(),),
        
    );
  }
}

AppBar _buildappbar() {
  return AppBar(
    backgroundColor: const Color.fromARGB(27, 78, 75, 73),
    title: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.menu,
            color: Colors.black,
            size: 30,
          ),
        ),
        const Text(
          'Home',
          style: TextStyle(fontSize: 35, fontFamily: 'Samantha'),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.dark_mode_sharp,
            size: 30,
          ),
        )
      ],
    ),
  );
}


                    // Container(
                    //   width: 200.0,
                    //   height: 40.0,
                    //   child: TextField(
                    //     keyboardType: TextInputType.number,
                    //     decoration: InputDecoration(
                    //         hintText: 'Enter a Year',
                    //         border: OutlineInputBorder(
                    //             borderSide: BorderSide(
                    //                 color: Colors.white,
                    //                 width: 2,
                    //                 style: BorderStyle.solid),
                    //             borderRadius: BorderRadius.circular(25)),
                    //         contentPadding: EdgeInsets.symmetric(
                    //             horizontal: 10, vertical: 5)),
                    //   ),
                    // ),
                    // IconButton(
                    //   onPressed: () {},
                    //   icon: Icon(
                    //     Icons.search,
                    //     color: Colors.white,
                    //     size: 30,
                    //   ),
                    // ),