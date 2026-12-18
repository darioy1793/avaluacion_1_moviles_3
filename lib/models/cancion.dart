class Cancion {
  String titulo = "";
  String artista = "";
  String genero = "";
  String duracion = "";
  int duracionSegundos = 0;
  String portada = "";
  String album = "";
  int anioAlbum = 0;
  int bpm = 0;
  List<String> premios = [];

  Cancion.fromJson(Map json) {
    titulo = json["title"];
    artista = json["artist"]["name"];
    genero = json["artist"]["genre"];
    duracion = json["duration"];
    duracionSegundos = json["duration_seconds"];
    portada = json["media"]["cover_image"];
    album = json["album"]["title"];
    anioAlbum = json["album"]["year"];
    bpm = json["bpm"];
    for (var premio in json["awards"]) {
      premios.add(premio);
    }
  }
}
