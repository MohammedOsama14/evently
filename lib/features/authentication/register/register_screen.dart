import 'package:evently_c15_mon/core/assets_manager.dart';
import 'package:evently_c15_mon/core/colors_manager.dart';
import 'package:evently_c15_mon/core/routes_manager.dart';
import 'package:evently_c15_mon/core/widgets/custom_elevated_button.dart';
import 'package:evently_c15_mon/core/widgets/custom_text_button.dart';
import 'package:evently_c15_mon/core/widgets/custom_text_form_field.dart';
import 'package:evently_c15_mon/l10n/app_localizations.dart';
import 'package:evently_c15_mon/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _repasswordController;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

@override
  void initState() {

    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _repasswordController = TextEditingController();
  }


  @override
  void dispose() {

    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _repasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(appLocalizations.register)),
      body: Padding(
        padding: REdgeInsets.symmetric(horizontal: 16.0),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                Image.asset(ImageAssets.eventlyLogo, width: 136.w, height: 186.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,

                  children: [
                    SizedBox(height: 24.h),
                    CustomTextFormField(
                      validator: (input){
                        if(input==null|| input.trim().isEmpty){
                          return "plz , enter your name";
                        }
                        if(input.length < 5){
                          return "plz , you should be name is 5 char ";
                        }
                        return null;
                      },
                      controller: _nameController,
                      label: appLocalizations.name,
                      prefixIcon: Icons.person,
                      keyboardType: TextInputType.name,
                    ),
                    SizedBox(height: 16.h),
                    CustomTextFormField(
                      validator: (input){
                        if(input==null|| input.trim().isEmpty){
                          return "plz , enter your Email";
                        }
                        if(input.length < 5){
                          return "plz , you should be email is 5 char ";
                        }
                        return null;
                      },
                      controller: _emailController,
                      label: appLocalizations.email,
                      prefixIcon: Icons.mail,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    SizedBox(height: 16.h),
                    CustomTextFormField(
                      validator: (input){
                        if(input==null|| input.trim().isEmpty){
                          return "plz , enter your password";
                        }
                        if(input.length < 6){
                          return "plz , you should be password biger 6 char ";
                        }
                        return null;
                      },
                      controller: _passwordController,
                      label: appLocalizations.password,
                      suffixIcon: Icons.visibility_off,
                      keyboardType: TextInputType.visiblePassword,
                    ),
                    SizedBox(height: 16.h),
                    CustomTextFormField(
                      validator: (input){
                        if(input==null|| input.trim().isEmpty){
                          return "plz , enter your name";
                        }
                        if(input != _passwordController.text){
                          return "password is not matching";
                        }
                        return null;
                      },
                      controller: _repasswordController,
                      label: appLocalizations.re_password,
                      suffixIcon: Icons.visibility_off,
                      keyboardType: TextInputType.visiblePassword,
                    ),
                    SizedBox(height: 16.h),
                    CustomElevatedButton(title: appLocalizations.create_account, onPress: _creatAcount),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          appLocalizations.already_have_account,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        CustomTextButton(
                          title: appLocalizations.login,
                          onPressed: () {
                            Navigator.pushReplacementNamed(
                              context,
                              RoutesManger.login,
                            );
                          },
                        ),
                      ],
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

  void _creatAcount(){

  if(formKey.currentState?.validate() == false) return null;
  UserModel user = UserModel(name: _nameController.text, email: _emailController.text, password: _passwordController.text,
      repassword: _repasswordController.text);

  }
}
