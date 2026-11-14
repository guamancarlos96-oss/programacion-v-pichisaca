class Cosecha {
  final String codigo;
  final String finca;
  final String cultivo;
  final double kilogramos;

  Cosecha({
    required this.codigo,
    required this.finca,
    required this.cultivo,
    required this.kilogramos,
  });

  // 1 quintal = 45.36 kg
  double get quintales => kilogramos / 45.36;
}