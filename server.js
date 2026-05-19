const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');

const app = express();

app.use(express.json());

app.use(cors({
  origin: '*'
}));

mongoose.connect(
  'mongodb://juliananguiano23b_db_user:ZQ7k9HqfzKArTkI7@ac-dvfn6ph-shard-00-00.dosdpmo.mongodb.net:27017,ac-dvfn6ph-shard-00-01.dosdpmo.mongodb.net:27017,ac-dvfn6ph-shard-00-02.dosdpmo.mongodb.net:27017/catalogo_peliculas?ssl=true&replicaSet=atlas-55nlhu-shard-0&authSource=admin&retryWrites=true&w=majority&appName=peliculas'
);

const movieSchema = new mongoose.Schema({

  titulo: String,
  anio: Number,
  director: String,
  genero: String,
  sinopsis: String,
  imagen: String,
});

const Movie = mongoose.model(
  'Movie',
  movieSchema
);

async function insertarPeliculas() {

  const total =
      await Movie.countDocuments();

  if (total > 0) {

    console.log(
      'Ya existen películas'
    );

    return;
  }

  const peliculas = [

    {
      titulo: 'Interstellar',

      anio: 2014,

      director:
          'Christopher Nolan',

      genero:
          'Ciencia ficción',

      sinopsis:
          'Un grupo de astronautas viaja por el espacio en busca de un nuevo hogar para la humanidad.',

      imagen:
          'https://th.bing.com/th/id/R.d4bbc24d802280077e8b38178aaa8ee4?rik=2wzBIPeSYEaPfw&pid=ImgRaw&r=0'
    },

    {
      titulo:
          'Avengers Endgame',

      anio: 2019,

      director:
          'Anthony Russo',

      genero: 'Acción',

      sinopsis:
          'Los Vengadores enfrentan a Thanos en la batalla final.',

      imagen:
          'https://m.media-amazon.com/images/I/81ExhpBEbHL.jpg'
    },

    {
      titulo:
          'Batman Begins',

      anio: 2005,

      director:
          'Christopher Nolan',

      genero: 'Acción',

      sinopsis:
          'Bruce Wayne inicia su camino como Batman.',

      imagen:
          'https://www.nochederock.com/wp-content/uploads/2018/07/batman_begins-706x1024.jpg'
    },

    {
      titulo:
          'The Matrix',

      anio: 1999,

      director:
          'Lana Wachowski',

      genero:
          'Ciencia ficción',

      sinopsis:
          'Neo descubre la verdad sobre la realidad.',

      imagen:
          'https://m.media-amazon.com/images/I/51EG732BV3L.jpg'
    },

    {
      titulo: 'Joker',

      anio: 2019,

      director:
          'Todd Phillips',

      genero: 'Drama',

      sinopsis:
          'La transformación de Arthur Fleck en Joker.',

      imagen:
          'https://tse2.mm.bing.net/th/id/OIP.imSEZhz0Ncoay7bxQn_mYQHaK-?r=0&rs=1&pid=ImgDetMain&o=7&rm=3'
    }
  ];

  await Movie.insertMany(
      peliculas);

  console.log(
      'Películas insertadas');
}

app.get('/movies', async (req, res) => {

  const movies =
      await Movie.find();

  res.json(movies);
});

app.post('/movies', async (req, res) => {

  const movie =
      new Movie(req.body);

  await movie.save();

  res.json(movie);
});

app.put('/movies/:id',
    async (req, res) => {

  try {

    const updatedMovie =
        await Movie.findByIdAndUpdate(

      req.params.id,

      req.body,

      { new: true }
    );

    res.json(updatedMovie);

  } catch (error) {

    res.status(500).json({
      error: error.message
    });
  }
});

app.delete('/movies/:id',
    async (req, res) => {

  await Movie.findByIdAndDelete(
      req.params.id);

  res.json({
    message:
        'Película eliminada'
  });
});

insertarPeliculas();

app.listen(3000, () => {

  console.log(
    'Servidor corriendo en puerto 3000'
  );
});