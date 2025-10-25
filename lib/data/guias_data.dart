class Guia {
  final String titulo;
  final String descripcion;
  final String icono;
  final String contenido;

  Guia({
    required this.titulo,
    required this.descripcion,
    required this.icono,
    required this.contenido,
  });
}

final List<Guia> guias = [
  Guia(
    titulo: "Corte o Hemorragia",
    descripcion: "Aprende qué hacer ante una herida sangrante.",
    icono: "assets/icons/bandage.png",
    contenido: """
1️⃣ Lava tus manos antes de tocar la herida.  
2️⃣ Aplica presión directa con una gasa limpia.  
3️⃣ No retires objetos clavados; mantenlos inmóviles.  
4️⃣ Si el sangrado no se detiene, llama al 105 inmediatamente.  
5️⃣ Eleva la zona afectada si es posible.
""",
  ),
  Guia(
    titulo: "Quemaduras",
    descripcion: "Guía rápida para tratar quemaduras leves o graves.",
    icono: "assets/icons/fire.png",
    contenido: """
1️⃣ Enfría la zona con agua corriente (no hielo) por 10-15 minutos.  
2️⃣ No revientes ampollas.  
3️⃣ Cubre con una gasa estéril o paño limpio.  
4️⃣ No apliques pomadas ni mantequilla.  
5️⃣ En caso de quemadura extensa, llama al 105.
""",
  ),
  Guia(
    titulo: "Desmayo",
    descripcion: "Pasos para actuar ante un desmayo o pérdida de conciencia.",
    icono: "assets/icons/faint.png",
    contenido: """
1️⃣ Coloca a la persona en el suelo, de espaldas.  
2️⃣ Eleva las piernas unos 30 cm.  
3️⃣ Afloja la ropa ajustada.  
4️⃣ Si no reacciona en un minuto, llama al 105.  
5️⃣ No le des de beber hasta que esté completamente consciente.
""",
  ),
];
