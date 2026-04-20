// ejercicio2.dart
// Ejercicio de Fragmentación de Versiones
// Analiza la adopción de versiones y determina estrategias de compatibilidad

void ejercicio2() {
  print("ANÁLISIS DE FRAGMENTACIÓN");
  print("=========================");
  
  // Crear lista de mapas con datos de versiones y adopción
  List<Map<String, dynamic>> versiones = [
    {"plataforma": "Android", "version": "15", "adopcion": 35},
    {"plataforma": "iOS", "version": "18", "adopcion": 75}
  ];
  
  // Definir umbral crítico de adopción
  int umbralCritico = 50;
  
  // Lista para guardar estrategias recomendadas
  List<Map<String, String>> estrategias = [];
  
  print("Umbral crítico de adopción: $umbralCritico%");
  print("");
  
  // Recorrer la lista de versiones con ciclo for
  for (var version in versiones) {
    String plataforma = version["plataforma"];
    String numeroVersion = version["version"];
    int adopcion = version["adopcion"];
    
    print("Analizando: $plataforma $numeroVersion");
    print("Tasa de adopción: $adopcion%");
    
    // Condicional para determinar si necesita estrategia
    if (adopcion < umbralCritico) {
      // Agregar estrategia a la lista
      estrategias.add({
        "plataforma": plataforma,
        "estrategia": "Aplicar retrocompatibilidad"
      });
      print("¡ADVERTENCIA! Adopción por debajo del umbral crítico");
      print("Estrategia recomendada: Aplicar retrocompatibilidad");
    } else {
      print("Adopción satisfactoria - Sin acción requerida");
    }
    print("---");
  }
  
  // Imprimir resultados finales
  print("\nESTRATEGIAS RECOMENDADAS:");
  print("========================");
  if (estrategias.isEmpty) {
    print("No se requieren estrategias especiales");
  } else {
    for (var estrategia in estrategias) {
      print("${estrategia["plataforma"]}: ${estrategia["estrategia"]}");
    }
  }
}
