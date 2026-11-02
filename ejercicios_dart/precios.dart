void main() {
  const double kgPorQuintal = 45.36;

  // Precios del cacao en USD por quintal
  List<double> preciosQuintal = [180.00, 195.50, 210.00, 225.75, 240.00];

  print('Conversión de precios del cacao');
  print('--------------------------------');

  for (final precio in preciosQuintal) {
    final double precioKg = precio / kgPorQuintal;
    print('${precio.toStringAsFixed(2)} USD/quintal = '
        '${precioKg.toStringAsFixed(2)} USD/kg');
  }
}