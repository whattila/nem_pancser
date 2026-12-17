import 'package:dio/dio.dart';
import 'package:nem_pancser/features/authentication/login/models/login.dto.dart';
import 'package:nem_pancser/features/authentication/registration/models/registration.dto.dart';
import 'package:nem_pancser/shared/network/dio.dart';
import 'package:nem_pancser/shared/services/pancser_client/pancser_client.dart';
import 'package:nem_pancser/shared/services/user_access_data_storage/user_access_data_storage.dart';
import 'dart:developer' as developer;

class AuthRepository {
  AuthRepository(
    this._pancserClient,
    this._userAccessDataStorage
  );

  final PancserClient _pancserClient;
  final UserAccessDataStorage _userAccessDataStorage;

  Future<void> login(LoginDto loginData) async {
    try {
      final userCredentials = await _pancserClient.login(loginDto: loginData);
      await _userAccessDataStorage.setUserAccessData(userCredentials);
    } on DioException catch (e) {
      throw AuthException(message: getDioErrorMessage(e));
    } catch (e, st) {
      developer.log('An exception occured during login:\n $e');
      developer.log('Stacktrace:\n $st');
      throw AuthException(message: 'Hiba a bejelentkezés során');
    }
  }

  Future<void> register(RegistrationDto registrationData) async {
    try {
      final userCredentials = await _pancserClient.register(registrationDto: registrationData);
      await _userAccessDataStorage.setUserAccessData(userCredentials);
    } on DioException catch (e) {
      throw AuthException(message: getDioErrorMessage(e));
    } catch (e, st) {
      developer.log('An exception occured during registration:\n $e');
      developer.log('Stacktrace:\n $st');
      throw AuthException(message: 'Hiba a bejelentkezés során');
    }
  }
  
  Future<void> logout() async {
    try {
      await _userAccessDataStorage.deleteUserAccessData();
    } catch (e, st) {
      developer.log('An exception occured during logout:\n $e');
      developer.log('Stacktrace:\n $st');
    }
  }
}

class AuthException implements Exception {
  const AuthException({required this.message});

  final String message;

  @override
  String toString() => message;
}