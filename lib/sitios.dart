class SitioTuristico {
  SitioTuristico({
    required this.nombre,
    required this.ubicacion,
    required this.descripcion,
    required this.imagen,
    required this.telefono,
    required this.latitud,
    required this.longitud,
    this.hayRutaTerrestre = true,
    this.notaRuta,
    this.esFavorito = false,
    this.favoritos = 0,
  });

  final String nombre;
  final String ubicacion;
  final String descripcion;
  final String imagen;
  // Teléfono de contacto (formato internacional, número de ejemplo).
  final String telefono;
  // Coordenadas usadas por el botón RUTA. Apuntan a un punto al que se
  // llega en carro (parqueadero, mirador o entrada), no a la cumbre o al
  // centro de una laguna, para que Google Maps pueda trazar la ruta.
  final double latitud;
  final double longitud;
  // false si no se puede llegar por carretera (p. ej. Galápagos).
  final bool hayRutaTerrestre;
  // Mensaje opcional que se muestra al abrir la ruta.
  final String? notaRuta;
  bool esFavorito;
  int favoritos;
}

final List<SitioTuristico> sitiosEcuador = [
  SitioTuristico(
    nombre: 'Islas Galápagos',
    ubicacion: 'Provincia de Galápagos, Ecuador',
    descripcion:
        'Archipiélago volcánico ubicado a unos 1.000 kilómetros de la costa '
        'ecuatoriana. Fue declarado Patrimonio Natural de la Humanidad en 1978 '
        'y es famoso por su fauna única, como las tortugas gigantes, las '
        'iguanas marinas y los piqueros de patas azules. Sus especies '
        'inspiraron a Charles Darwin en su teoría de la evolución.',
    imagen: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/ff/Bartoleme_Island.jpg/960px-Bartoleme_Island.jpg',
    telefono: '+593 5 252 6174',
    latitud: -0.2833,
    longitud: -90.55,
    hayRutaTerrestre: false,
    notaRuta: 'No hay ruta por carretera a Galápagos (se llega en avión); se muestra su ubicación.',
    esFavorito: true,
    favoritos: 58,
  ),
  SitioTuristico(
    nombre: 'Volcán Cotopaxi',
    ubicacion: 'Provincia de Cotopaxi, Ecuador',
    descripcion:
        'Con 5.897 metros de altura, es uno de los volcanes activos más altos '
        'del mundo. Se encuentra dentro del Parque Nacional Cotopaxi, donde '
        'se puede visitar la laguna de Limpiopungo, hacer senderismo, '
        'ciclismo de montaña y subir hasta el refugio José Rivas.',
    imagen: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/74/V%C3%B3lcan_Cotopaxi.jpg/960px-V%C3%B3lcan_Cotopaxi.jpg',
    telefono: '+593 3 281 2222',
    latitud: -0.6572,
    longitud: -78.4384,
    favoritos: 47,
  ),
  SitioTuristico(
    nombre: 'Centro Histórico de Quito',
    ubicacion: 'Quito, Pichincha, Ecuador',
    descripcion:
        'Uno de los centros históricos mejor conservados de América. En 1978 '
        'Quito fue declarada, junto con Cracovia, el primer Patrimonio '
        'Cultural de la Humanidad. Destacan la Plaza Grande, la iglesia de '
        'La Compañía de Jesús y el convento de San Francisco.',
    imagen: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/d8/Quito_Centro_Hist%C3%B3rico.JPG/960px-Quito_Centro_Hist%C3%B3rico.JPG',
    telefono: '+593 2 257 0786',
    latitud: -0.2190,
    longitud: -78.5114,
    favoritos: 41,
  ),
  SitioTuristico(
    nombre: 'Ciudad Mitad del Mundo',
    ubicacion: 'San Antonio de Pichincha, Quito, Ecuador',
    descripcion:
        'Complejo turístico donde se levanta un monumento de 30 metros que '
        'marca la línea ecuatorial. Los visitantes pueden pararse con un pie '
        'en cada hemisferio y recorrer el museo etnográfico ubicado en el '
        'interior del monumento.',
    imagen: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/b7/Mitad_del_Mundo_01.jpg/960px-Mitad_del_Mundo_01.jpg',
    telefono: '+593 2 239 4803',
    latitud: -0.0022,
    longitud: -78.4559,
    favoritos: 35,
  ),
  SitioTuristico(
    nombre: 'Laguna del Quilotoa',
    ubicacion: 'Provincia de Cotopaxi, Ecuador',
    descripcion:
        'Laguna formada dentro del cráter de un volcán, a unos 3.900 metros '
        'sobre el nivel del mar. Tiene cerca de 3 kilómetros de diámetro y '
        'aguas de color verde esmeralda. Se puede bajar caminando hasta la '
        'orilla, remar en kayak y recorrer el famoso Quilotoa Loop.',
    imagen: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/29/Panorama_quilotoa_crater_lake_ecuador.jpg/960px-Panorama_quilotoa_crater_lake_ecuador.jpg',
    telefono: '+593 3 281 4100',
    latitud: -0.8663,
    longitud: -78.9160,
    favoritos: 39,
  ),
  SitioTuristico(
    nombre: 'Pailón del Diablo',
    ubicacion: 'Baños de Agua Santa, Tungurahua, Ecuador',
    descripcion:
        'Impresionante cascada del río Verde, de aproximadamente 80 metros de '
        'caída, ubicada en la Ruta de las Cascadas. Senderos y puentes '
        'colgantes permiten acercarse a la caída de agua y sentir su fuerza '
        'desde muy cerca.',
    imagen: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/2c/Colage_pailon_del_diablo.jpg/960px-Colage_pailon_del_diablo.jpg',
    telefono: '+593 3 274 0483',
    latitud: -1.4047,
    longitud: -78.2958,
    favoritos: 44,
  ),
  SitioTuristico(
    nombre: 'Catedral de la Inmaculada Concepción',
    ubicacion: 'Cuenca, Azuay, Ecuador',
    descripcion:
        'Conocida como la Catedral Nueva, es símbolo de Cuenca por sus '
        'cúpulas azules. Se encuentra frente al Parque Calderón, en el '
        'centro histórico de la ciudad, declarado Patrimonio Cultural de la '
        'Humanidad en 1999.',
    imagen: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/38/Cuenca_Ecuador_1106.jpg/960px-Cuenca_Ecuador_1106.jpg',
    telefono: '+593 7 284 2079',
    latitud: -2.8973,
    longitud: -79.0054,
    favoritos: 33,
  ),
  SitioTuristico(
    nombre: 'Parque Nacional Yasuní',
    ubicacion: 'Orellana y Pastaza, Ecuador',
    descripcion:
        'Área protegida de más de un millón de hectáreas en la Amazonía '
        'ecuatoriana, considerada una de las zonas con mayor biodiversidad '
        'del planeta. Es Reserva de la Biosfera desde 1989 y territorio del '
        'pueblo waorani. Se recorre en canoa por ríos y lagunas.',
    imagen: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/8b/Napo_Wildlife_Center_Ecolodge.JPG/960px-Napo_Wildlife_Center_Ecolodge.JPG',
    telefono: '+593 6 288 0110',
    latitud: -0.4514,
    longitud: -76.9742,
    notaRuta: 'La ruta llega hasta Coca; al Yasuní se continúa en canoa.',
    favoritos: 29,
  ),
  SitioTuristico(
    nombre: 'Volcán Chimborazo',
    ubicacion: 'Provincia de Chimborazo, Ecuador',
    descripcion:
        'Con 6.263 metros, es la montaña más alta del Ecuador y el punto de '
        'la superficie terrestre más alejado del centro de la Tierra. En la '
        'Reserva de Producción de Fauna Chimborazo se pueden observar '
        'vicuñas, llamas y alpacas.',
    imagen: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/e1/Chimborazo_desde_San_Juan.jpg/960px-Chimborazo_desde_San_Juan.jpg',
    telefono: '+593 3 296 3700',
    latitud: -1.4746,
    longitud: -78.8460,
    favoritos: 37,
  ),
  SitioTuristico(
    nombre: 'Complejo Arqueológico Ingapirca',
    ubicacion: 'Provincia de Cañar, Ecuador',
    descripcion:
        'Es el sitio arqueológico inca más importante del Ecuador. Fue un '
        'lugar ceremonial de las culturas cañari e inca, y su construcción '
        'más conocida es el Templo del Sol, levantado con piedras talladas '
        'que encajan sin argamasa.',
    imagen: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/0/03/Ecuador_ingapirca_inca_ruins.jpg/960px-Ecuador_ingapirca_inca_ruins.jpg',
    telefono: '+593 7 221 7107',
    latitud: -2.5422,
    longitud: -78.8756,
    favoritos: 31,
  ),
];
