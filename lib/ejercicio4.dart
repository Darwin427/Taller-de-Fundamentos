// ejercicio4.dart
// Ejercicio de Seguridad
// Analiza características de seguridad de las plataformas móviles

void ejercicio4() {
  print("ANÁLISIS DE SEGURIDAD");
  print("====================");
  
  // Crear lista de mapas con datos de seguridad de plataformas
  List<Map<String, dynamic>> plataformasSeguridad = [
    {"nombre": "iOS", "esCerrado": true, "permiteSideloading": false},
    {"nombre": "Android", "esCerrado": false, "permiteSideloading": true}
  ];
  
  // Lista para guardar plataformas aprobadas
  List<String> aprobados = [];
  
  print("Criterio de aprobación: esCerrado == true && permiteSideloading == false");
  print("");
  
  // Recorrer la lista con ciclo for
  for (var plataforma in plataformasSeguridad) {
    String nombre = plataforma["nombre"];
    bool esCerrado = plataforma["esCerrado"];
    bool permiteSideloading = plataforma["permiteSideloading"];
    
    print("Analizando plataforma: $nombre");
    print("  Es cerrado: ${esCerrado ? "Sí" : "No"}");
    print("  Permite sideloading: ${permiteSideloading ? "Sí" : "No"}");
    
    // Condicional para determinar si cumple criterio de seguridad
    if (esCerrado == true && permiteSideloading == false) {
      aprobados.add(nombre);
      print("  -> APROBADA (cumple criterios de seguridad)");
    } else {
      print("  -> NO APROBADA (no cumple criterios de seguridad)");
    }
    print("---");
  }
  
  // Imprimir resultados finales usando forEach
  print("\nPLATAFORMAS APROBADAS:");
  print("====================");
  if (aprobados.isEmpty) {
    print("Ninguna plataforma cumple los criterios de seguridad");
  } else {
    aprobados.forEach((plataforma) {
      print("  $plataforma");
    });
  }
  
  print("\nRESUMEN:");
  print("Total de plataformas analizadas: ${plataformasSeguridad.length}");
  print("Total de plataformas aprobadas: ${aprobados.length}");
  print("Porcentaje de aprobación: ${(aprobados.length / plataformasSeguridad.length * 100).toStringAsFixed(1)}%");
}
