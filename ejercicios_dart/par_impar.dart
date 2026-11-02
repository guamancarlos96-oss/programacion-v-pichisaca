// Función flecha: devuelve "par" o "impar"
String tipoParcela(int numero) => numero % 2 == 0 ? 'par' : 'impar';

void main() {
  List<int> parcelas = [1, 4, 7, 12, 25];

  for (final p in parcelas) {
    print('La parcela $p es ${tipoParcela(p)}');
  }
}