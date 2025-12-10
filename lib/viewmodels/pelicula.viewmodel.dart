import 'package:ap_mvvm/services/pelicula.service.dart';
import 'package:flutter/cupertino.dart';

import '../models/pelicula.model.dart';

class PeliculaViewModel extends ChangeNotifier{
  final PeliculaService _peliculaService = PeliculaService();
  List<Pelicula> _peliculas = [];
  bool _cargando = false;
  List<Pelicula> get peliculas => _peliculas;
  bool get cargando => _cargando;

  Future<void> fetchPelicula() async{
    _cargando = true;
    notifyListeners();
    _peliculas = await _peliculaService.fetchPeliculas();
    _cargando = false;
    notifyListeners();
  }
}