import 'package:dio/dio.dart';
import 'package:nem_pancser/features/authentication/login/models/login.dto.dart';
import 'package:nem_pancser/features/authentication/registration/models/registration.dto.dart';
import 'package:nem_pancser/shared/network/dio.dart';
import 'package:nem_pancser/shared/services/pancser_client/pancser_client.dart';
import 'package:nem_pancser/shared/services/user_access_data_storage/models/user_access_data.model.dart';
import 'package:nem_pancser/shared/services/user_access_data_storage/user_access_data_storage.dart';
import 'dart:developer' as developer;

class AuthRepository {
  AuthRepository(
    this._pancserClient,
    this._userAccessDataStorage
  );

  final PancserClient _pancserClient;
  final UserAccessDataStorage _userAccessDataStorage;

  Future<void> login(LoginDto loginData) => _signIn(loginData, _pancserClient.login);

  Future<void> register(RegistrationDto registrationData) => _signIn(registrationData, _pancserClient.register);

  Future<void> logout() async {
    try {
      await _userAccessDataStorage.deleteUserAccessData();
    } catch (e, st) {
      developer.log(e.toString());
      developer.log('Stacktrace:\n $st');
    }
  }

  Future<void> _signIn<T>(T signInDto, Future<UserAccessData> Function({required T dto}) signInMethod) async {
    try {
      final userCredentials = await signInMethod(dto: signInDto);
      await _userAccessDataStorage.setUserAccessData(userCredentials);
    } on DioException catch (e) {
      throw AuthException(message: getDioErrorMessage(e));
    } catch (e, st) {
      developer.log(e.toString());
      developer.log('Stacktrace:\n $st');
      throw AuthException(message: 'Hiba a bejelentkezés során');
    }
  }
}

class AuthException implements Exception {
  const AuthException({required this.message});

  final String message;

  @override
  String toString() => message;
}