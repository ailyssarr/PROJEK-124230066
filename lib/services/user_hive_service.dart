import 'package:hive/hive.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:shared_preferences/shared_preferences.dart';


class UserHiveService {
  static const _boxName = 'usersBox';
  static const _key = 'mySuperSecretKey1234567890123456'; 
  static final _iv = encrypt.IV.fromUtf8('1234567890123456'); 

 
  static Future<Box> _openBox() async {
    return await Hive.openBox(_boxName);
  }

  
  static String encryptPassword(String password) {
    final key = encrypt.Key.fromUtf8(_key);
    final encrypter = encrypt.Encrypter(encrypt.AES(key));
    final encrypted = encrypter.encrypt(password, iv: _iv);
    return encrypted.base64;
  }

  
  static String decryptPassword(String encrypted) {
    final key = encrypt.Key.fromUtf8(_key);
    final encrypter = encrypt.Encrypter(encrypt.AES(key));
    return encrypter.decrypt64(encrypted, iv: _iv);
  }

  
  static Future<void> register(String username, String password) async {
    final box = await _openBox();

    if (box.containsKey(username)) {
      throw Exception('Username sudah terdaftar!');
    }

    final encryptedPassword = encryptPassword(password);
    await box.put(username, encryptedPassword);
  }

  
  static Future<bool> login(String username, String password) async {
    final box = await _openBox();

    if (!box.containsKey(username)) return false;

    final storedEncrypted = box.get(username);
    final storedPassword = decryptPassword(storedEncrypted);

    return storedPassword == password;
  }

  
  static Future<void> logout() async {
    final box = await _openBox();
    await box.close();
  }

  
  static Future<void> printAllUsers() async {
    final box = await _openBox();
    print('Data users: ${box.toMap()}');
  }

    static Future<void> saveSession(String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('username', username);
  }

  
  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('isLoggedIn');
    await prefs.remove('username');
  }

  
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isLoggedIn') ?? false;
  }
}
