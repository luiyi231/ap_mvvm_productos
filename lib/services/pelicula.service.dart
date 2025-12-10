import '../models/pelicula.model.dart';

class PeliculaService{
  Future<List<Pelicula>>fetchPeliculas() async{
    await Future.delayed(Duration(seconds: 3));
    return [
      Pelicula("Lasociedad de la nieve", "J.A. Bayona", "Drama", 2023),
      Pelicula("Un vecino grunon", "Marc Forster", "Comedia", 2022),
      Pelicula("La viuda negra", "Carlos Sedes", "Crimen", 2025)
    ];
  }
}