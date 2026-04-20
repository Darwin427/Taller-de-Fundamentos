// ejercicio1.dart
// Ejercicio de Monetización - ROI (Retorno de Inversión)
// Analiza el gasto promedio de usuarios por plataforma y determina rentabilidad

void ejercicio1() {
  print("ANÁLISIS DE MONETIZACIÓN - ROI");
  print("===============================");
  
  // Crear lista de mapas con datos de plataformas móviles
  List<Map<String, dynamic>> plataformas = [
    {"nombre": "Android", "gastoPromedio": 6.7},
    {"nombre": "iOS", "gastoPromedio": 12.5}
  ];
  
  // Mapa para guardar las recomendaciones finales
  Map<String, String> recomendacionFinal = {};
  
  // Recorrer la lista de plataformas con ciclo for
  for (var plataforma in plataformas) {
    String nombre = plataforma["nombre"];
    double gasto = plataforma["gastoPromedio"];
    
    print("Analizando plataforma: $nombre");
    print("Gasto promedio: \$${gasto.toStringAsFixed(1)}");
    
    // Condicional para determinar rentabilidad
    if (gasto > 10) {
      recomendacionFinal[nombre] = "Alta Rentabilidad";
      print("Recomendación: Alta Rentabilidad");
    } else {
      recomendacionFinal[nombre] = "Baja Rentabilidad";
      print("Recomendación: Baja Rentabilidad");
    }
    print("---");
  }
  
  // Imprimir resultados finales
  print("\nRESULTADOS FINALES:");
  print("===================");
  recomendacionFinal.forEach((plataforma, recomendacion) {
    print("$plataforma: $recomendacion");
  });
}
