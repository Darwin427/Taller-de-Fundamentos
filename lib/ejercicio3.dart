// ejercicio3.dart
// Ejercicio de Perfiles de Usuario
// Analiza los atributos de cada plataforma y hace match con perfiles de usuario

void ejercicio3() {
  print("ANÁLISIS DE PERFILES DE USUARIO");
  print("===============================");
  
  // Mapa de perfiles de usuario con sus preferencias
  Map<String, List<String>> perfilesUsuario = {
    "Hardcore": ["Customizacion", "Sideloading"],
    "Ejecutivo": ["Estabilidad", "Seguridad"]
  };
  
  // Mapa de atributos por plataforma
  Map<String, List<String>> atributosPlataforma = {
    "Android": ["Customizacion", "Sideloading"],
    "iOS": ["Estabilidad", "Seguridad"]
  };
  
  // Mapa para guardar las recomendaciones finales
  Map<String, String> recomendaciones = {};
  
  print("Perfiles de usuario definidos:");
  perfilesUsuario.forEach((perfil, preferencias) {
    print("- $perfil: ${preferencias.join(", ")}");
  });
  print("");
  
  print("Atributos por plataforma:");
  atributosPlataforma.forEach((plataforma, atributos) {
    print("- $plataforma: ${atributos.join(", ")}");
  });
  print("");
  
  // Recorrer cada perfil con ciclo for
  for (String perfil in perfilesUsuario.keys) {
    List<String> preferencias = perfilesUsuario[perfil]!;
    print("Analizando perfil: $perfil");
    print("Preferencias requeridas: ${preferencias.join(", ")}");
    
    String mejorPlataforma = "";
    int mejorCoincidencia = 0;
    
    // Recorrer cada plataforma para encontrar la mejor opción
    for (String plataforma in atributosPlataforma.keys) {
      List<String> atributos = atributosPlataforma[plataforma]!;
      int coincidencias = 0;
      
      // Contar coincidencias usando ciclo y condicional
      for (String preferencia in preferencias) {
        if (atributos.contains(preferencia)) {
          coincidencias++;
        }
      }
      
      print("  $plataforma: $coincidencias/${preferencias.length} coincidencias");
      
      // Determinar si es la mejor plataforma
      if (coincidencias > mejorCoincidencia) {
        mejorCoincidencia = coincidencias;
        mejorPlataforma = plataforma;
      }
    }
    
    // Guardar recomendación
    recomendaciones[perfil] = mejorPlataforma;
    print("  -> Plataforma recomendada: $mejorPlataforma ($mejorCoincidencia coincidencias)");
    print("---");
  }
  
  // Imprimir resultados finales
  print("\nRECOMENDACIONES FINALES:");
  print("=======================");
  recomendaciones.forEach((perfil, plataforma) {
    print("$perfil: $plataforma");
  });
}
