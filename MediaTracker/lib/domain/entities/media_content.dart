enum MediaType { movie, series }

class MediaContent {
  final int code;
  final String title;
  final String director;
  final String genre;
  final DateTime releaseDate;
  final String platform;
  final MediaType type;
  final int? durationMinutes;
  final int? seasons;
  final int? episodes;

  MediaContent({
    required this.code,
    required this.title,
    required this.director,
    required this.genre,
    required this.releaseDate,
    required this.platform,
    required this.type,
    this.durationMinutes,
    this.seasons,
    this.episodes,
  }) {
    // El code debe ser positivo
    if (code <= 0) {
      throw ArgumentError('El código debe ser un entero positivo: $code');
    }

    // Los textos no pueden estar vacíos ni ser solo espacios
    _validateText(title, 'title');
    _validateText(director, 'director');
    _validateText(genre, 'genre');
    _validateText(platform, 'platform');

    // Validaciones específicas según el tipo
    if (type == MediaType.movie) {
      if (durationMinutes == null || durationMinutes! <= 0) {
        throw ArgumentError('Una película debe tener una duración positiva');
      }
      if (seasons != null || episodes != null) {
        throw ArgumentError(
          'Una película no puede tener temporadas ni episodios',
        );
      }
    } else {
      if (seasons == null || seasons! <= 0) {
        throw ArgumentError(
          'Una serie debe tener un número de temporadas positivo',
        );
      }
      if (episodes == null || episodes! <= 0) {
        throw ArgumentError(
          'Una serie debe tener un número de episodios positivo',
        );
      }
      if (durationMinutes != null) {
        throw ArgumentError('Una serie no puede tener duración en minutos');
      }
    }
  }

  // Metodo auxiliar para la validación de los Strings
  static void _validateText(String value, String fieldName) {
    if (value.trim().isEmpty) {
      throw ArgumentError('El campo $fieldName no puede estar vacío');
    }
  }
}
