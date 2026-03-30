import 'dart:io';

void main() {
  print('PROGRAM KONVERSI SUHU SEDERHANA');

  for (int i = 1; i <= 3; i++) {
    print('\nPercobaan ke-$i');

    print('Pilih jenis konversi suhu');
    print('1. Celcius Ke Farenheit');
    print('2. Fahrenheit Ke Celcius');
    print('3. Celcius ke Kelvin');

    stdout.write('Masukkan Angka (1\2\3):');
    String? pilihan = stdin.readLineSync();

    if (pilihan == '1') {
      stdout.write('Masukkan Suhu Dalam Celcius');
      double? celcius = double.tryParse(stdin.readLineSync() ?? '');

      if (celcius != null) {
        double fahrenheit = (celcius * 9 / 5) + 32;
        print('hasil: $celcius°C = ${fahrenheit.toStringAsFixed(2)})°F');
      } else {
        print('Error: Input Tidak valid');
      }
    } else if (pilihan == '2') {
      stdout.write('masukkan Suhu dalam Fahrenheit: ');
      double? fahrenheit = double.tryParse(stdin.readLineSync() ?? '');

      if (fahrenheit != null) {
        double celcius = (fahrenheit - 32) * 5 / 9;
        print('hasil: $fahrenheit°F = ${celcius.toStringAsFixed(2)}°C');
      } else {
        print('Error: Input Tidak valid');
      }
    } else if (pilihan == '3') {
      stdout.write('masukkan Suhu dalam Celcius: ');
      double? celcius = double.tryParse(stdin.readLineSync() ?? '');

      if (celcius != null) {
        double kelvin = (celcius + 273.15);
        print('hasil: $celcius°F = ${kelvin.toStringAsFixed(2)}°C');
      } else {
        print('Error: Input Tidak valid');
      }
    } else {
      print('Error: Pilihan Tidak Valid');
    }
  }
  print('Terimakasih Telah Menggunakan program ini');
}
