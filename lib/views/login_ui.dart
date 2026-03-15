import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
 
class LoginUi extends StatefulWidget {
  const LoginUi({super.key});
 
  @override
  State<LoginUi> createState() => _LoginUiState();
}
 
class _LoginUiState extends State<LoginUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            top: 35,
            bottom: 45,
            left: 30,
            right: 30,
          ),
          child: Center(
            child: Column(
              children: [
                //ส่วนปุ่มไอคอนย้อนกลับ
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 30,
                    ),
                  ),
                ),
                //ส่วนรูปภาพ logo
                Align(
                  alignment: Alignment.centerLeft,
                  child: Image.asset(
                    'assets/images/logo.png',
                    width: 180,
                    height: 180,
                    fit: BoxFit.cover,
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'welcome back',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Make it work, make it right, make it fast',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                //ส่วนของอีเมล
                SizedBox(height: 20,),
                TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    prefixIcon: Icon(
                      Icons.person,
                      color: const Color.fromARGB(255, 111, 255, 0),
                    ),
                    hint: Text(
                      'E-mail',
                      style: TextStyle(
                        color: Colors.grey
                      ),
                    ),
                    contentPadding: EdgeInsets.all(22),
                  ),
                ),
                SizedBox(height: 20,),
                //ส่วนป้อนรหัสผ่าน
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    prefixIcon: Icon(
                      FontAwesomeIcons.fingerprint,
                      color: const Color.fromARGB(255, 0, 255, 68),
                    ),
                    hint: Text(
                      'Password',
                      style: TextStyle(
                        color: Colors.grey
                      ),
                    ),
                    contentPadding: EdgeInsets.all(22),
                    suffix: Icon(
                      Icons.visibility_off,
                      color: Colors.grey,
                    ),
                    //ส่วนป้อนรหัสผ่าน
                  ),
                ),
                //ส่วนปุ่ม forgot...
                SizedBox(height: 20,),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: (){},
                    child: Text(
                      'Forget Password',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                //ส่วนปุ่มล็อกอิน
                SizedBox(height: 20,),
                ElevatedButton(
                    onPressed: () {},
                    // ignore: sort_child_properties_last
                    child: Text(
                      'LOGIN',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      fixedSize: Size(
                        MediaQuery.of(context).size.width,
                        50,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      backgroundColor: Colors.black,
                    ),
                  ),
                  //ส่วนข้อความ
                  SizedBox(height: 20,),
                  Text(
                    'OR'
                  ),
                  //ส่วนของปุ่ม google
                  SizedBox(height: 20,),
                  OutlinedButton(
                    //เปิดไปหน้า login UI แบบย้อนกลับได้
                    onPressed: () {},
                    // ignore: sort_child_properties_last
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/googlelogo.png',
                          width: 25,
                          height: 25,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(width: 10,),
                        Text(
                          'Sign-in with Google',
                        ),
                      ],
                    ),
                    style: OutlinedButton.styleFrom(
                      fixedSize: Size(
                        MediaQuery.of(context).size.width,
                        50,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  //ส่วนข้อความ Dont กับ sign up
                  SizedBox(height: 20,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have account?",
                      ),
                      TextButton(
                    onPressed: (){},
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
