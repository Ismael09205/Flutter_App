import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import 'sitios.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Sitios turísticos del Ecuador';
    // Paleta "verde andino": Flutter genera los tonos intermedios a partir
    // del color semilla, y fijamos el verde, el dorado y el fondo crema.
    const Color verdeAndino = Color(0xFF2E5E3E);
    const Color dorado = Color(0xFFD4A017);
    const Color crema = Color(0xFFFAF7F0);
    final ColorScheme colores = ColorScheme.fromSeed(
      seedColor: verdeAndino,
      primary: verdeAndino,
      secondary: dorado,
      surface: crema,
    );
    return MaterialApp(
      title: appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colores,
        scaffoldBackgroundColor: crema,
        // Poppins para todos los textos de la app.
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: AppBarTheme(
          backgroundColor: colores.primary,
          foregroundColor: colores.onPrimary,
          titleTextStyle: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: colores.onPrimary,
          ),
        ),
        cardTheme: const CardThemeData(color: Colors.white),
      ),
      home: const PaginaPrincipal(titulo: appTitle),
    );
  }
}

// PaginaPrincipal maneja el estado de favoritos de todos los sitios
// (el padre maneja el estado, como ParentWidget en la guía).
class PaginaPrincipal extends StatefulWidget {
  const PaginaPrincipal({super.key, required this.titulo});

  final String titulo;

  @override
  State<PaginaPrincipal> createState() => _PaginaPrincipalState();
}

class _PaginaPrincipalState extends State<PaginaPrincipal> {
  final List<SitioTuristico> _sitios = sitiosEcuador;
  final PageController _controlador = PageController(viewportFraction: 0.85);
  int _paginaActual = 0;

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  void _cambiarFavorito(SitioTuristico sitio, bool nuevoValor) {
    setState(() {
      if (nuevoValor) {
        sitio.favoritos += 1;
      } else {
        sitio.favoritos -= 1;
      }
      sitio.esFavorito = nuevoValor;
    });
  }

  void _abrirDetalle(SitioTuristico sitio) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => DetalleSitio(
          sitio: sitio,
          onFavoritoChanged: (valor) => _cambiarFavorito(sitio, valor),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Sin AppBar: el encabezado es el único título de la pantalla.
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EncabezadoInicio(titulo: widget.titulo, cantidad: _sitios.length),
            // Expanded: el carrusel ocupa todo el alto que sobra,
            // en lugar de una altura fija que deja espacios en blanco.
            Expanded(
              child: PageView.builder(
                controller: _controlador,
                itemCount: _sitios.length,
                onPageChanged: (index) => setState(() => _paginaActual = index),
                itemBuilder: (context, index) {
                  final SitioTuristico sitio = _sitios[index];
                  return TarjetaSitio(
                    sitio: sitio,
                    onTap: () => _abrirDetalle(sitio),
                    onFavoritoChanged: (valor) =>
                        _cambiarFavorito(sitio, valor),
                  );
                },
              ),
            ),
            IndicadorPaginas(
              cantidad: _sitios.length,
              actual: _paginaActual,
            ),
          ],
        ),
      ),
    );
  }
}

// Encabezado de la pantalla inicial (reemplaza a la AppBar).
class EncabezadoInicio extends StatelessWidget {
  const EncabezadoInicio({
    super.key,
    required this.titulo,
    required this.cantidad,
  });

  final String titulo;
  final int cantidad;

  @override
  Widget build(BuildContext context) {
    final ThemeData tema = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: tema.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
              height: 1.15,
              color: tema.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 8),
          // Línea dorada como acento bajo el título.
          Container(
            width: 48,
            height: 4,
            decoration: BoxDecoration(
              color: tema.colorScheme.secondary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$cantidad lugares para conocer',
            style: tema.textTheme.bodyLarge?.copyWith(
              color: tema.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

// Puntitos que indican en qué tarjeta del carrusel estamos.
class IndicadorPaginas extends StatelessWidget {
  const IndicadorPaginas({
    super.key,
    required this.cantidad,
    required this.actual,
  });

  final int cantidad;
  final int actual;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colores = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(cantidad, (index) {
          final bool activo = index == actual;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            height: 8,
            width: activo ? 22 : 8,
            decoration: BoxDecoration(
              color: activo ? colores.primary : colores.outlineVariant,
              borderRadius: BorderRadius.circular(4),
            ),
          );
        }),
      ),
    );
  }
}

// Tarjeta del carrusel con la imagen y la información del sitio.
class TarjetaSitio extends StatelessWidget {
  const TarjetaSitio({
    super.key,
    required this.sitio,
    required this.onTap,
    required this.onFavoritoChanged,
  });

  final SitioTuristico sitio;
  final VoidCallback onTap;
  final ValueChanged<bool> onFavoritoChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: ImageSection(image: sitio.imagen)),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            sitio.nombre,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Text(
                          sitio.ubicacion,
                          style: TextStyle(color: Colors.grey[500]),
                        ),
                      ],
                    ),
                  ),
                  FavoriteWidget(
                    isFavorited: sitio.esFavorito,
                    favoriteCount: sitio.favoritos,
                    onChanged: onFavoritoChanged,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Pantalla de detalle: reutiliza el diseño original de la app.
class DetalleSitio extends StatefulWidget {
  const DetalleSitio({
    super.key,
    required this.sitio,
    required this.onFavoritoChanged,
  });

  final SitioTuristico sitio;
  final ValueChanged<bool> onFavoritoChanged;

  @override
  State<DetalleSitio> createState() => _DetalleSitioState();
}

class _DetalleSitioState extends State<DetalleSitio> {
  void _handleFavoritoChanged(bool nuevoValor) {
    widget.onFavoritoChanged(nuevoValor);
    // Redibuja el detalle con el nuevo estado guardado en el padre.
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final SitioTuristico sitio = widget.sitio;
    return Scaffold(
      appBar: AppBar(
        // Nombres largos pasan a una segunda línea en vez de cortarse con "...".
        title: Text(
          sitio.nombre,
          maxLines: 2,
          softWrap: true,
          overflow: TextOverflow.visible,
          style: const TextStyle(fontSize: 16, height: 1.25),
        ),
      ),
      // #docregion add-widget
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 240, child: ImageSection(image: sitio.imagen)),
            TitleSection(
              name: sitio.nombre,
              location: sitio.ubicacion,
              isFavorited: sitio.esFavorito,
              favoriteCount: sitio.favoritos,
              onFavoriteChanged: _handleFavoritoChanged,
            ),
            ButtonSection(sitio: sitio),
            TextSection(description: sitio.descripcion),
          ],
        ),
      ),
      // #enddocregion add-widget
    );
  }
}

class TitleSection extends StatelessWidget {
  const TitleSection({
    super.key,
    required this.name,
    required this.location,
    required this.isFavorited,
    required this.favoriteCount,
    required this.onFavoriteChanged,
  });

  final String name;
  final String location;
  final bool isFavorited;
  final int favoriteCount;
  final ValueChanged<bool> onFavoriteChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            /*1*/
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /*2*/
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(location, style: TextStyle(color: Colors.grey[500])),
              ],
            ),
          ),
          /*3*/
          FavoriteWidget(
            isFavorited: isFavorited,
            favoriteCount: favoriteCount,
            onChanged: onFavoriteChanged,
          ),
        ],
      ),
    );
  }
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key, required this.sitio});

  final SitioTuristico sitio;

  void _mostrarMensaje(BuildContext context, String mensaje) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(mensaje)));
  }

  // LLAMAR: abre el marcador del teléfono con el número del sitio.
  Future<void> _llamar(BuildContext context) async {
    final Uri uri = Uri(
      scheme: 'tel',
      path: sitio.telefono.replaceAll(' ', ''),
    );
    final bool ok = await launchUrl(uri);
    if (!ok && context.mounted) {
      _mostrarMensaje(context, 'No se pudo abrir el marcador telefónico');
    }
  }

  // RUTA: abre Google Maps con indicaciones hasta el sitio.
  // Si no hay carretera (Galápagos), solo muestra el lugar en el mapa.
  Future<void> _abrirRuta(BuildContext context) async {
    final String coordenadas = '${sitio.latitud},${sitio.longitud}';
    final Uri uri = sitio.hayRutaTerrestre
        ? Uri.https('www.google.com', '/maps/dir/', {
            'api': '1',
            'destination': coordenadas,
            'travelmode': 'driving',
          })
        : Uri.https('www.google.com', '/maps/search/', {
            'api': '1',
            'query': coordenadas,
          });
    if (sitio.notaRuta != null) {
      _mostrarMensaje(context, sitio.notaRuta!);
    }
    final bool ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      _mostrarMensaje(context, 'No se pudo abrir el mapa');
    }
  }

  // COMPARTIR: abre el menú de compartir del sistema.
  Future<void> _compartir(BuildContext context) async {
    final String enlaceMapa =
        'https://www.google.com/maps/search/?api=1&query='
        '${sitio.latitud},${sitio.longitud}';
    final String texto =
        '¡Mira este sitio turístico del Ecuador!\n\n'
        '${sitio.nombre}\n'
        '${sitio.ubicacion}\n\n'
        '${sitio.descripcion}\n\n'
        'Ubicación: $enlaceMapa';
    try {
      await SharePlus.instance.share(
        ShareParams(text: texto, subject: sitio.nombre),
      );
    } catch (_) {
      if (context.mounted) {
        _mostrarMensaje(context, 'No se pudo compartir');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).colorScheme.primary;
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ButtonWithText(
            color: color,
            icon: Icons.call,
            label: 'LLAMAR',
            onPressed: () => _llamar(context),
          ),
          ButtonWithText(
            color: color,
            icon: Icons.near_me,
            label: 'RUTA',
            onPressed: () => _abrirRuta(context),
          ),
          ButtonWithText(
            color: color,
            icon: Icons.share,
            label: 'COMPARTIR',
            onPressed: () => _compartir(context),
          ),
        ],
      ),
    );
  }
}

class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final Color color;
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    // InkWell da la respuesta visual (efecto ripple) al tocar el botón.
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(description, softWrap: true),
    );
  }
}

// #docregion image-asset
class ImageSection extends StatelessWidget {
  const ImageSection({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    // #docregion image-asset
    return Image.network(
      image,
      width: 600,
      fit: BoxFit.cover,
      headers: const {'User-Agent': 'FlutterApp/1.0 (proyecto academico)'},
      loadingBuilder: (context, child, progreso) => progreso == null
          ? child
          : const Center(child: CircularProgressIndicator()),
      errorBuilder: (context, error, stackTrace) =>
          const Center(child: Text('No se pudo cargar la imagen')),
    );
    // #enddocregion image-asset
  }
}
// #enddocregion image-section

// #docregion favorite-widget
// FavoriteWidget ya no guarda su propio estado: lo recibe del padre
// y le avisa los cambios con onChanged (como TapboxB en la guía).
class FavoriteWidget extends StatelessWidget {
  const FavoriteWidget({
    super.key,
    required this.isFavorited,
    required this.favoriteCount,
    required this.onChanged,
  });

  final bool isFavorited;
  final int favoriteCount;
  final ValueChanged<bool> onChanged;

  // #docregion toggle-favorite
  void _toggleFavorite() {
    onChanged(!isFavorited);
  }
  // #enddocregion toggle-favorite

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(0),
          child: IconButton(
            padding: const EdgeInsets.all(0),
            alignment: Alignment.center,
            icon: (isFavorited
                ? const Icon(Icons.star)
                : const Icon(Icons.star_border)),
            color: Colors.red[500],
            onPressed: _toggleFavorite,
          ),
        ),
        // Ancho mínimo (no fijo): el número crece si tiene más dígitos
        // y siempre se muestra en una sola línea.
        ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 18),
          child: Text(
            '$favoriteCount',
            maxLines: 1,
            softWrap: false,
          ),
        ),
      ],
    );
  }
}
// #enddocregion favorite-widget
