import 'dart:math';

// Fungsi menghitung volume kubus
// Rumus: sisi x sisi x sisi
double volumeKubus(double sisi) {
  return sisi * sisi * sisi;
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
