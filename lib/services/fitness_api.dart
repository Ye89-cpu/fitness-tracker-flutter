import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/history_item.dart';

class FitnessApi {
  FitnessApi();
  //super base client
  // client is C R U D
  final SupabaseClient client = Supabase.instance.client;

  String get userId{
    final user = client.auth.currentUser;

    if (user==null){
      throw Exception('User not Found');
    }
    return user.id;
  }
  

  //login function
  Future<void> login({
    required String emailOrUsername,
    required String password,
  })async{
    String email = emailOrUsername.trim();
    
    if (email.contains('@')){
      final result =await client.rpc(
        'get_email_by_username',
        params: {'p-username': email},
      ); 
      if (result==null){
        throw Exception('Username is not fount');
      }
      email = result.toString();

      }
      await client.auth.signInWithPassword(
        email: email,
        password: password,
      );
  }
  

  // register function
  Future<void> register({
    required String fullName,
    required String username,
    required String email,
    required String password,
    required String phone,
    required String gender,
    required String age,
    required String weightKg,
    required String heightCm,
    required String goal,
    required String activityLevel,

  }) async{
    await client.auth.signUp(
      email: email.trim(),
      password: password.trim(),

      //save user information with metadata
      data: {
        'fullname':fullName.trim(),
        'username':username.trim(),
        'phone':phone.trim(),
        'genter':gender.trim(),
        'age':gender.trim(),
        'weightKg': weightKg.trim(),
        'goal':goal.trim(),
        'activitylevel': activityLevel.trim(),
      }
    );
  }


  //logout function
  Future<void> logout() async{
    await client.auth.signOut();
  }

  //profile select data
  Future<Map<String, dynamic>?> getProfile() async{
    final data = await client
    .from('proflie')
    .select()
    .eq('id', userId)
    .maybeSingle();

    return data;
  }

  
  //


}