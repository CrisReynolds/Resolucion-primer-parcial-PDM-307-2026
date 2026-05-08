class Biblioteca {
  String nombre;
  String ciudad;
  int totalLibros;

  Biblioteca(this.nombre, this.ciudad, this.totalLibros);

  void prestarLibro(int cantidad) {
    if (cantidad <= 0) {
      print('La cantidad debe ser mayor a 0.');
    } else if (cantidad > totalLibros) {
      print('No hay suficientes libros. Disponibles: $totalLibros');
    } else {
      totalLibros -= cantidad;
      print('Se prestaron $cantidad libro(s). Quedan: $totalLibros');
    }
  }

  void devolver(int cantidad) {
    if (cantidad <= 0) {
      print('La cantidad a devolver debe ser mayor a 0.');
    } else {
      totalLibros += cantidad;
      print('Se devolvieron $cantidad libro(s). Total ahora: $totalLibros');
    }
  }

  void mostrarEstado() {
    print(
      'Biblioteca: $nombre | Ciudad: $ciudad | Libros disponibles: $totalLibros',
    );
  }
}

class BibliotecaUniversitaria extends Biblioteca {
  int cupoEstudiantes;
  int _estudiantesRegistrados = 0;

  BibliotecaUniversitaria(
    String nombre,
    String ciudad,
    int totalLibros,
    this.cupoEstudiantes,
  ) : super(nombre, ciudad, totalLibros);

  void registrarEstudiante() {
    if (_estudiantesRegistrados >= cupoEstudiantes) {
      print('Cupo lleno. No se pueden registrar más estudiantes.');
    } else {
      _estudiantesRegistrados++;
      print(
        'Estudiante registrado. Total: $_estudiantesRegistrados / $cupoEstudiantes',
      );
    }
  }

  @override
  void mostrarEstado() {
    super.mostrarEstado();
    print(
      'Estudiantes registrados: $_estudiantesRegistrados / $cupoEstudiantes',
    );
  }
}

void main() {
  BibliotecaUniversitaria bu = BibliotecaUniversitaria(
    'Biblioteca UTO',
    'Oruro',
    100,
    3,
  );

  bu.mostrarEstado();
  bu.prestarLibro(10);
  bu.devolver(5);
  bu.registrarEstudiante();
  bu.registrarEstudiante();
  bu.registrarEstudiante();
  bu.registrarEstudiante(); // Aqui muestra el cupo lleno
  bu.mostrarEstado();
}
