import 'package:flutter/material.dart';
import 'package:football/utils/storage_util.dart';
import 'package:theme_mode_handler/theme_mode_manager_interface.dart';

class AppTheme extends IThemeModeManager {

  @override
  Future<String> loadThemeMode() async {
    print('🎨 Loading theme mode...');
    final prefs = await StorageUtil.getPref();
    final themeValue = prefs.getString('theme_mode') ?? 'system';
    print('🎨 Theme loaded: $themeValue');
    return themeValue;
  }

  @override
  Future<bool> saveThemeMode(String value) async {
    print('🎨 Saving theme mode: $value');
    final prefs = await StorageUtil.getPref();
    return await prefs.setString('theme_mode', value);
  }

}