import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();


  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.red
      ),
      child: Scaffold(
         appBar: AppBar(
           title: Text("登录"),
         ),
         body: Center(
            child: Padding(padding: EdgeInsets.all(10.0),
            child: Flex(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                direction: Axis.vertical,
                spacing: 10.0,
              
                children: <Widget>[
                   TextField(
                      maxLength: 6,
                      controller: _usernameController,
                      decoration: InputDecoration(
                        // border: OutlineInputBorder(),
                        hintText: '请输入账户名',
                      ),
                      onChanged:(value) => {
                        print('用户名: $value'),
                      },
                    ),
                    TextFormField(
                      controller: _passwordController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: '请输入密码',
                      ),
                    ),
                    // 登录按钮
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        minimumSize: Size(100, 50),
                      ),
                      onPressed: (){
                    }, child: Text("登录"))
                ],
            ),),
        ),
      
         floatingActionButton: FloatingActionButton(
          onPressed: (){
            // Navigator.pushNamed(context, "/");
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  // Retrieve the text that the user has entered by using the
                  // TextEditingController.
                  content: Text('账号: ${_usernameController.text} 密码: ${_passwordController.text}'),
                );
              },
            );
          },
          child: Icon(Icons.back_hand),
        ),
      )

    );
  }
}