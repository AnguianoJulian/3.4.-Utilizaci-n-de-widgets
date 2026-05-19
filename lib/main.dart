import 'package:flutter/material.dart';
import 'models/movie.dart';
import 'services/api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Catálogo de Películas',

      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),

      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          image: DecorationImage(
            image:
                AssetImage('assets/fondo.jpg'),
            fit: BoxFit.cover,
          ),
        ),

        child: Container(
          color:
              Colors.black.withOpacity(0.7),

          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [

              const Text(
                'Catálogo de Películas',

                style: TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              ElevatedButton(

                onPressed: () {

                  Navigator.push(
                    context,

                    MaterialPageRoute(
                      builder: (_) =>
                          const CatalogScreen(),
                    ),
                  );
                },

                child: const Text(
                  'Entrar al catálogo',
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(

                onPressed: () {

                  Navigator.push(
                    context,

                    MaterialPageRoute(
                      builder: (_) =>
                          const AdminScreen(),
                    ),
                  );
                },

                child: const Text(
                  'Administración',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CatalogScreen extends StatefulWidget {

  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() =>
      _CatalogScreenState();
}

class _CatalogScreenState
    extends State<CatalogScreen> {

  final ApiService apiService =
      ApiService();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Películas'),
      ),

      body: FutureBuilder<List<Movie>>(

        future: apiService.getMovies(),

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {

            return const Center(
              child: Text(
                  'Error al cargar películas'),
            );
          }

          final movies = snapshot.data!;

          return ListView.builder(

            itemCount: movies.length,

            itemBuilder: (context, index) {

              final movie = movies[index];

              return Card(
                margin:
                    const EdgeInsets.all(10),

                child: ListTile(

                  leading: Image.network(
                    movie.imagen,
                    width: 50,
                    fit: BoxFit.cover,
                  ),

                  title:
                      Text(movie.titulo),

                  subtitle:
                      Text(movie.genero),

                  onTap: () {

                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (_) =>
                            DetailScreen(
                          movie: movie,
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {

  final Movie movie;

  const DetailScreen({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(movie.titulo),
      ),

      body: SingleChildScrollView(

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            ClipRRect(

              borderRadius:
                  const BorderRadius.only(
                bottomLeft:
                    Radius.circular(25),

                bottomRight:
                    Radius.circular(25),
              ),

              child: Image.network(
                movie.imagen,

                width: double.infinity,

                height: 500,

                fit: BoxFit.contain,

                errorBuilder:
                    (context,
                        error,
                        stackTrace) {

                  return Container(

                    height: 300,

                    color:
                        Colors.grey.shade300,

                    child: const Center(

                      child: Icon(
                        Icons
                            .image_not_supported,

                        size: 80,
                      ),
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding:
                  const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    movie.titulo,

                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    'Año: ${movie.anio}',

                    style:
                        const TextStyle(
                      fontSize: 18,
                    ),
                  ),

                  Text(
                    'Director: ${movie.director}',

                    style:
                        const TextStyle(
                      fontSize: 18,
                    ),
                  ),

                  Text(
                    'Género: ${movie.genero}',

                    style:
                        const TextStyle(
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Sinopsis',

                    style: TextStyle(
                      fontSize: 24,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    movie.sinopsis,

                    style:
                        const TextStyle(
                      fontSize: 18,
                    ),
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

class AdminScreen extends StatefulWidget {

  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() =>
      _AdminScreenState();
}

class _AdminScreenState
    extends State<AdminScreen> {

  final ApiService apiService =
      ApiService();

  final tituloController =
      TextEditingController();

  final anioController =
      TextEditingController();

  final directorController =
      TextEditingController();

  final generoController =
      TextEditingController();

  final sinopsisController =
      TextEditingController();

  final imagenController =
      TextEditingController();

  void agregarPelicula() async {

    await apiService.addMovie(
      titulo: tituloController.text,

      anio:
          int.parse(anioController.text),

      director:
          directorController.text,

      genero:
          generoController.text,

      sinopsis:
          sinopsisController.text,

      imagen:
          imagenController.text,
    );

    limpiarCampos();

    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(
        content:
            Text('Película agregada'),
      ),
    );

    setState(() {});
  }

  void limpiarCampos() {

    tituloController.clear();

    anioController.clear();

    directorController.clear();

    generoController.clear();

    sinopsisController.clear();

    imagenController.clear();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
            const Text('Administración'),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(16),

        child: SingleChildScrollView(

          child: Column(
            children: [

              TextField(
                controller:
                    tituloController,

                decoration:
                    const InputDecoration(
                  labelText: 'Título',
                ),
              ),

              TextField(
                controller:
                    anioController,

                decoration:
                    const InputDecoration(
                  labelText: 'Año',
                ),
              ),

              TextField(
                controller:
                    directorController,

                decoration:
                    const InputDecoration(
                  labelText: 'Director',
                ),
              ),

              TextField(
                controller:
                    generoController,

                decoration:
                    const InputDecoration(
                  labelText: 'Género',
                ),
              ),

              TextField(
                controller:
                    sinopsisController,

                decoration:
                    const InputDecoration(
                  labelText: 'Sinopsis',
                ),
              ),

              TextField(
                controller:
                    imagenController,

                decoration:
                    const InputDecoration(
                  labelText:
                      'URL Imagen',
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(

                onPressed:
                    agregarPelicula,

                child: const Text(
                    'Agregar película'),
              ),

              const SizedBox(height: 30),

              FutureBuilder<List<Movie>>(

                future:
                    apiService.getMovies(),

                builder:
                    (context, snapshot) {

                  if (!snapshot.hasData) {

                    return const
                        CircularProgressIndicator();
                  }

                  final movies =
                      snapshot.data!;

                  return ListView.builder(

                    shrinkWrap: true,

                    physics:
                        const NeverScrollableScrollPhysics(),

                    itemCount:
                        movies.length,

                    itemBuilder:
                        (context, index) {

                      final movie =
                          movies[index];

                      return Card(

                        child: ListTile(

                          title:
                              Text(movie.titulo),

                          trailing: Row(

                            mainAxisSize:
                                MainAxisSize.min,

                            children: [

                              IconButton(

                                icon: const Icon(
                                  Icons.edit,
                                  color:
                                      Colors.blue,
                                ),

                                onPressed: () {

                                  showDialog(
                                    context:
                                        context,

                                    builder: (_) {

                                      final editTitulo =
                                          TextEditingController(
                                        text: movie
                                            .titulo,
                                      );

                                      final editAnio =
                                          TextEditingController(
                                        text: movie
                                            .anio
                                            .toString(),
                                      );

                                      final editDirector =
                                          TextEditingController(
                                        text: movie
                                            .director,
                                      );

                                      final editGenero =
                                          TextEditingController(
                                        text: movie
                                            .genero,
                                      );

                                      final editSinopsis =
                                          TextEditingController(
                                        text: movie
                                            .sinopsis,
                                      );

                                      final editImagen =
                                          TextEditingController(
                                        text: movie
                                            .imagen,
                                      );

                                      return AlertDialog(

                                        title:
                                            const Text(
                                          'Editar película',
                                        ),

                                        content:
                                            SingleChildScrollView(

                                          child:
                                              Column(
                                            mainAxisSize:
                                                MainAxisSize.min,

                                            children: [

                                              TextField(
                                                controller:
                                                    editTitulo,

                                                decoration:
                                                    const InputDecoration(
                                                  labelText:
                                                      'Título',
                                                ),
                                              ),

                                              TextField(
                                                controller:
                                                    editAnio,

                                                decoration:
                                                    const InputDecoration(
                                                  labelText:
                                                      'Año',
                                                ),
                                              ),

                                              TextField(
                                                controller:
                                                    editDirector,

                                                decoration:
                                                    const InputDecoration(
                                                  labelText:
                                                      'Director',
                                                ),
                                              ),

                                              TextField(
                                                controller:
                                                    editGenero,

                                                decoration:
                                                    const InputDecoration(
                                                  labelText:
                                                      'Género',
                                                ),
                                              ),

                                              TextField(
                                                controller:
                                                    editSinopsis,

                                                decoration:
                                                    const InputDecoration(
                                                  labelText:
                                                      'Sinopsis',
                                                ),
                                              ),

                                              TextField(
                                                controller:
                                                    editImagen,

                                                decoration:
                                                    const InputDecoration(
                                                  labelText:
                                                      'URL Imagen',
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                        actions: [

                                          TextButton(

                                            onPressed:
                                                () {

                                              Navigator.pop(
                                                  context);
                                            },

                                            child:
                                                const Text(
                                              'Cancelar',
                                            ),
                                          ),

                                          ElevatedButton(

                                            onPressed:
                                                () async {

                                              await apiService
                                                  .updateMovie(

                                                id:
                                                    movie.id,

                                                titulo:
                                                    editTitulo.text,

                                                anio:
                                                    int.parse(
                                                  editAnio.text,
                                                ),

                                                director:
                                                    editDirector.text,

                                                genero:
                                                    editGenero.text,

                                                sinopsis:
                                                    editSinopsis.text,

                                                imagen:
                                                    editImagen.text,
                                              );

                                              Navigator.pop(
                                                  context);

                                              setState(
                                                  () {});
                                            },

                                            child:
                                                const Text(
                                              'Guardar',
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                              ),

                              IconButton(

                                icon: const Icon(
                                  Icons.delete,
                                  color:
                                      Colors.red,
                                ),

                                onPressed:
                                    () async {

                                  await apiService
                                      .deleteMovie(
                                          movie.id);

                                  setState(() {});
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}