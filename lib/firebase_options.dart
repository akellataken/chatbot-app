import 'dart:convert';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

class DefaultFirebaseOptions {
  static const String _localConfigPath = '.firebase_options.local.json';

  static Future<FirebaseOptions> loadCurrentPlatform() async {
    final file = File(_localConfigPath);
    if (!await file.exists()) {
      throw Exception(
        'Missing $_localConfigPath. Firebase cannot be initialized.',
      );
    }

    final rawJson = await file.readAsString();
    final decoded = jsonDecode(rawJson);
    if (decoded is! Map<String, dynamic>) {
      throw FormatException(
        'Expected $_localConfigPath to contain a JSON object.',
      );
    }

    final platformKey = Platform.isAndroid
        ? 'android'
        : Platform.isIOS
            ? 'ios'
            : Platform.isMacOS
                ? 'macos'
                : Platform.isWindows
                    ? 'windows'
                    : Platform.isLinux
                        ? 'linux'
                        : throw UnsupportedError(
                            'Unsupported platform for Firebase config.',
                          );

    final platformConfig = decoded[platformKey];
    if (platformConfig is! Map<String, dynamic>) {
      throw FormatException(
        'Missing "$platformKey" config in $_localConfigPath.',
      );
    }

    return FirebaseOptions(
      apiKey: platformConfig['apiKey'] as String,
      appId: platformConfig['appId'] as String,
      messagingSenderId: platformConfig['messagingSenderId'] as String,
      projectId: platformConfig['projectId'] as String,
      authDomain: platformConfig['authDomain'] as String?,
      measurementId: platformConfig['measurementId'] as String?,
      databaseURL: platformConfig['databaseURL'] as String?,
      storageBucket: platformConfig['storageBucket'] as String?,
      trackingId: platformConfig['trackingId'] as String?,
      deepLinkURLScheme: platformConfig['deepLinkURLScheme'] as String?,
      androidClientId: platformConfig['androidClientId'] as String?,
      iosClientId: platformConfig['iosClientId'] as String?,
      iosBundleId: platformConfig['iosBundleId'] as String?,
      appGroupId: platformConfig['appGroupId'] as String?,
    );
  }
}