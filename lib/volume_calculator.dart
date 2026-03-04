import 'dart:math';

// Fungsi menghitung volume kubus
// Rumus: sisi x sisi x sisi
double volumeKubus(double sisi) {
  return sisi * sisi * sisi;
}

// Fungsi menghitung volume tabung
// Rumus: pi x r x r x tinggi
double volumeTabung(double r, double tinggi) {
  return pi * r * r * tinggi;
}

// Fungsi menghitung volume kerucut
// Rumus: 1/3 x pi x r x r x tinggi
double volumeKerucut(double r, double tinggi) {
  return (1 / 3) * pi * r * r * tinggi;
}

// Fungsi menghitung volume bola
// Rumus: 4/3 x pi x r x r x r
double volumeBola(double r) {
  return (4 / 3) * pi * r * r * r;
}

// Fungsi menghitung volume limas
// Rumus: 1/3 x panjang x lebar x tinggi
double volumeLimas(double panjang, double lebar, double tinggi) {
  return (1 / 3) * panjang * lebar * tinggi;
}
