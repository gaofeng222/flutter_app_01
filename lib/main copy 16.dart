import 'package:flutter/material.dart';

void main() =>  runApp(const MyWidget());

class MyWidget  extends StatefulWidget {
  const MyWidget();

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  
  TextEditingController _phoneController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  
  bool _isShowPass = true;


  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      
      home: Scaffold(
        appBar: AppBar(
          title: const Text('登录'),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          alignment: Alignment.center,
          child: Column(
             children: [
                 Container(
                   padding: EdgeInsets.all(10),
                   height: 300,
                   child: Column(
                     children: [
                        Container(
                          width: double.infinity,
                          child: Text("欢迎使用登录系统",style: TextStyle(fontSize: 20),),
                          margin: EdgeInsets.only(
                            bottom: 30
                          ),
                        ),
                        TextField(
                          controller: _phoneController,
                          decoration: InputDecoration(
                            hintText: '请输入用户名',
                            labelText: '用户名',
                            prefixIcon: Icon(Icons.person),
                            // 修改border颜色
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(25)
                            ),
                            fillColor: Color.fromARGB(255, 222, 219, 207),
                            filled: true,
                          ),
                        ),
                        SizedBox(height: 20,),
                        TextField(
                          controller: _passwordController,
                          obscureText: _isShowPass,
                          obscuringCharacter: '*',
                          decoration: InputDecoration(
                            hintText: '请输入密码',
                            labelText: '密码',
                            prefixIcon: Icon(Icons.password),
                            border: OutlineInputBorder(
                               borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(25)
                            ),
                            fillColor: Color.fromARGB(255, 222, 219, 207),
                            filled: true,
                            // 密码输入框
                            suffixIcon: IconButton(
                              icon: _isShowPass?Icon(Icons.remove_red_eye): Icon(Icons.remove_red_eye_outlined),
                              onPressed: (){
                                setState(() {
                                  _isShowPass = !_isShowPass;
                                });
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: 20,),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color:Colors.lightGreen,
                            borderRadius: BorderRadius.circular(30)
                          ),
                          child: TextButton(
                            child: Text('登录',style: TextStyle(color: Colors.white),),
                            onPressed: (){
                              var phone = _phoneController.text;
                              var password = _passwordController.text;
                              print('phone: $phone, password: $password');
                            },
                          ),
                        )
                     ],
                   ),
                 )

             ],
          ),
        ),
      )
    );
  }
}

