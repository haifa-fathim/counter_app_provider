import 'package:counter_app_provider/controller/counterProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Provider = context.watch<Counterprovider>();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title:   Text("example of provider",
        style: TextStyle(
          color: Colors.white
        ),
        ),
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              Provider.count.toString(),
              style: TextStyle(
                color: Colors.black,
                fontSize: 50,
                fontWeight: FontWeight.bold
              ),
            ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                       ElevatedButton(onPressed: (){
                    context.read<Counterprovider>().increasment();
                   }, child: Text("+",
                   style: TextStyle(
                    height: 2,
                    fontWeight: FontWeight.bold
                   ),
                   
                   )),
                   SizedBox(
                    height: 20,
                   ),
                      ElevatedButton(onPressed: (){
                    context.read<Counterprovider>().decreasment();
                   }, child: Text("-",
                   style: TextStyle(
                    height: 2,
                    fontWeight: FontWeight.bold
                   ),
                   
                   ),
                   
                   ),
                   SizedBox(
                    height: 20,
                   )
                    ],
                  )
          ],
        ),
      ),
    );
  }
}
