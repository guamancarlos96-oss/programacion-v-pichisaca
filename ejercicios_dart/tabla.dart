void main() {
  print('Tabla de multiplicar: cajas por lotes (1 a 5)');

  for (int cajas = 1; cajas <= 10; cajas++) {
    for (int lotes = 1; lotes <= 5; lotes++) {
      print('$cajas cajas x $lotes lotes = ${cajas * lotes} cajas en total');
    }
    print('-----------------------------');
  }
}