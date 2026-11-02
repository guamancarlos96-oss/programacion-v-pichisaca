void main() {
  // Variable nula
  String? estado;

  // Operador ?? para mostrar un mensaje por defecto
  print('Estado del clima: ${estado ?? "Sin datos disponibles"}');

  // Ahora asignamos un valor y usamos switch
  estado = 'nublado';

  switch (estado) {
    case 'soleado':
      print('Día soleado: ideal para la cosecha.');
      break;
    case 'nublado':
      print('Día nublado: revisa el pronóstico antes de salir.');
      break;
    case 'lluvia':
      print('Lluvia: protege el cacao y evita cosechar.');
      break;
    default:
      print('Estado desconocido.');
  }
}