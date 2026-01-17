import 'package:flutter/material.dart';
import 'user_model.dart';
import 'api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'รายชื่อผู้ใช้งาน'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[50],
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: FutureBuilder<List<User>>(
        future: ApiService.fetchUser(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("เกิดข้อผิดพลาด"));
          }
          final users = snapshot.data!;
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return Container(
                  child: Row(
                      children: [
                        Image.network(user.avatar,width: 100,),

                        Container(
                          padding: EdgeInsets.all(20),
                          child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                          Text(user.name,style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                          Text("อายุ :${user.age}  เมือง :${user.city}",style: TextStyle(fontSize: 16),),
                          Text("วันเกิด :${user.birthday}",style: TextStyle(fontSize: 16),),
                        ],
                        ),
                        )


              ],
              ),
              );
            },
          );
        },
      ),
    );
  }
}
