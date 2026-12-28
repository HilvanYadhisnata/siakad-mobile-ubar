import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:siakad_mobile_ubar/core/theme/app_theme.dart';

void main() {
  test('palet terang dan gelap sesuai Penpot', () {
    expect(AppTheme.lightScheme.brightness, Brightness.light);
    expect(AppTheme.darkScheme.brightness, Brightness.dark);
    expect(AppTheme.lightScheme.primary, AppTheme.primary);
    expect(AppTheme.darkScheme.surface, const Color(0xFF0F1726));
    expect(AppStatusColors.dark.success, const Color(0xFF8FD19A));
  });
}
