// ejercicio5.dart
// Ejercicio de Inteligencia Artificial
// Analiza capacidades de IA en diferentes plataformas móviles

void ejercicio5() {
  print("ANÁLISIS DE CAPACIDADES DE IA");
  print("=============================");
  
  // Lista de capacidades requeridas por el usuario
  List<String> capacidadesUsuario = [
    "Traducción en vivo",
    "Generación de contenido",
    "Resumen de web"
  ];
  
  // Mapa de plataformas IA con sus capacidades
  Map<String, List<String>> plataformasIA = {
    "Gemini": [
      "Traducción en vivo",
      "Generación de contenido", 
      "Resumen de web",
      "Análisis de imágenes",
      "Asistente personal"
    ],
    "Siri": [
      "Traducción en vivo",
      "Recordatorios",
      "Control de dispositivo",
      "Búsquedas básicas"
    ]
  };
  
  print("Capacidades requeridas por el usuario:");
  for (String capacidad in capacidadesUsuario) {
    print("- $capacidad");
  }
  print("");
  
  print("Capacidades por plataforma:");
  plataformasIA.forEach((plataforma, capacidades) {
    print("$plataforma: ${capacidades.length} capacidades");
    for (String capacidad in capacidades) {
      print("  - $capacidad");
    }
    print("");
  });
  
  // Variables para seguimiento
  String mejorPlataforma = "";
  int mejorCumplimiento = 0;
  
  // Recorrer cada plataforma con forEach
  plataformasIA.forEach((plataforma, capacidades) {
    print("Evaluando plataforma: $plataforma");
    
    int capacidadesCumplidas = 0;
    List<String> capacidadesFaltantes = [];
    
    // Recorrer capacidades requeridas
    for (String requerida in capacidadesUsuario) {
      if (capacidades.contains(requerida)) {
        capacidadesCumplidas++;
        print("  $requerida: CUMPLE");
      } else {
        capacidadesFaltantes.add(requerida);
        print("  $requerida: NO CUMPLE");
      }
    }
    
    // Calcular porcentaje de cumplimiento
    double porcentajeCumplimiento = (capacidadesCumplidas / capacidadesUsuario.length) * 100;
    
    print("  Resumen: $capacidadesCumplidas/${capacidadesUsuario.length} capacidades cumplidas");
    print("  Porcentaje: ${porcentajeCumplimiento.toStringAsFixed(1)}%");
    
    if (capacidadesFaltantes.isNotEmpty) {
      print("  Capacidades faltantes: ${capacidadesFaltantes.join(", ")}");
    }
    
    // Determinar si es la mejor plataforma
    if (capacidadesCumplidas > mejorCumplimiento) {
      mejorCumplimiento = capacidadesCumplidas;
      mejorPlataforma = plataforma;
    }
    
    print("---");
  });
  
  // Imprimir recomendación final
  print("\nRECOMENDACIÓN FINAL:");
  print("===================");
  print("La mejor plataforma para el usuario es: $mejorPlataforma");
  print("Cumple con $mejorCumplimiento/${capacidadesUsuario.length} capacidades requeridas");
  
  if (mejorCumplimiento == capacidadesUsuario.length) {
    print("¡CUMPLE CON TODOS LOS REQUERIMIENTOS!");
  } else {
    print("Aún falta por cumplir ${capacidadesUsuario.length - mejorCumplimiento} capacidades");
  }
}
