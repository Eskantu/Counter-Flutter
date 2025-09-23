import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SharedPreferencesStorage {
  static const String channelName =
      'com.example.simpleAndroidWidgetExample/storage';

  static Future<bool?> setValue(String key, int value) async {
    /// Set the channel name to the app bundle id
    const platformChannel = MethodChannel(channelName);

    try {
      debugPrint('Setting value $value for key $key');
      final result = await platformChannel.invokeMethod('setValue', {
        'key': key,
        'value': value,
      });
      debugPrint('Set value result: $result');
      return result;
    } catch (err) {
      debugPrint('Error $err');
      return null;
    }
  }

  static Future<int?> getValue(String key) async {
    /// Set the channel name to the app bundle id
    const platformChannel = MethodChannel(channelName);

    try {
      /// Invoke the method to get the preferences in the native side
      debugPrint('Getting value for key $key');
      final result = await platformChannel.invokeMethod('getValue', {
        'key': key,
      });
      debugPrint('Get value result: $result');
      return result;
    } catch (err) {
      debugPrint('Error $err');
      return null;
    }
  }
}
