
import 'package:flutter_test/flutter_test.dart';
import 'package:kuis_mola2/helper.dart';

void main() {
  test('Menguji format salam dengan nama normal', () {
    expect(formatSalam('Nama Anda'), 'Halo, Nama Anda');
  });

  test('Menguji format salam dengan nama kosong', () {
    expect(
      () => formatSalam(''),
      throwsA(isA<ArgumentError>()),
    );
  });
}
