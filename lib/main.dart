import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: ListViewDemoPage());
  }
}

class ListViewDemoPage extends StatelessWidget {
  ListViewDemoPage({super.key});

  // Este es nuestro modelo. En este ejemplo está predefinido (solo para fines de demostración).
  final songs = [
    Song(trackNumber: 1, title: 'I Saw Her Standing There'),
    Song(trackNumber: 2, title: 'Misery'),
    Song(trackNumber: 3, title: 'Anna (Go to Him)'),
    Song(trackNumber: 4, title: 'Chains'),
    Song(trackNumber: 5, title: 'Boys'),
    Song(trackNumber: 6, title: 'Ask Me Why'),
    Song(trackNumber: 7, title: 'Please Please Me'),
  ];

  // Cuando el usuario hace doble toque en cualquier canción, queremos hacer algo. En este caso, simplemente imprimir
  // su título (revisar la consola de depuración). Ten en cuenta que esta función recibe un objeto Song del
  // SongWidget. Así que el flujo de trabajo es el siguiente: 1) ListView crea muchos objetos SongWidget
  // y le da un objeto Song a cada uno de ellos; 2) cada SongWidget hace lo que
  // quiera con el objeto Song que recibe; 3) cuando el usuario hace doble toque en un SongWidget, este
  // ejecuta la función que se le pasó como parámetro. Este último paso es importante:
  // SongWidget tiene dos parámetros: un objeto Song y una Función. El objeto Song es el
  // dato que necesita para mostrar algunos textos, etc. La Función es simplemente eso, una función.
  // El SongWidget puede decidir no hacer nada con ella. Pero también puede decidir llamarla
  // (ejecutarla) en algún momento.
  // Tal vez estés pensando... ¿por qué no imprimimos el título de esta canción desde el propio widget
  // y así no necesitamos esta función para nada? Y eso es correcto. Pero en muchos
  // casos necesitarás hacer algo con el modelo (la lista de canciones). Y no
  // tienes acceso a él desde SongWidget (y NO DEBERÍAS TENER ACCESO DESDE ALLÍ).
  // Así que la responsabilidad del widget es solo informar cuando el usuario hace doble toque en él, para que
  // alguna otra parte de nuestra aplicación pueda hacer lo que necesite.
  void doSomething(Song song) {
    // ignore: avoid_print
    print(song.title);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demostración de ListView y GestureDetector'),
      ),
      body: ListView(
        children: songs
            .map((song) => SongWidget(song: song, onDoubleTap: doSomething))
            .toList(),
      ),
    );
  }
}

// Esto debería estar en su propio archivo, por supuesto. Está aquí solo para fines de demostración.
class Song {
  final int trackNumber;
  final String title;

  Song({required this.trackNumber, required this.title});
}

// Esto debería estar en su propio archivo, por supuesto. Está aquí solo para fines de demostración.
class SongWidget extends StatelessWidget {
  final Song song;
  final Function onDoubleTap;

  const SongWidget({super.key, required this.song, required this.onDoubleTap});

  // Por favor, lee los comentarios en orden 1-2-3.
  @override
  Widget build(BuildContext context) {
    // 3 - Finalmente, como queremos que nuestro widget sea capaz de responder a algunos gestos, envolvemos
    // todo usando un widget GestureDetector. En este caso solo usamos el gesto de doble toque,
    // pero podríamos añadir más propiedades para detectar más gestos usando este mismo
    // GestureDetector, sin necesidad de añadir nuevos widgets.
    return GestureDetector(
      onDoubleTap: () {
        onDoubleTap(song);
      },
      // 2 - Como queremos algo de espacio libre alrededor de los textos, envolvemos el widget Column con este
      // widget Padding. Su único propósito es añadir algo de relleno alrededor de la Column.
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        // 1 - Column es en realidad el widget "principal" en este método build(). Queremos mostrar
        // dos cadenas de texto y usamos una Column para eso. Nada nuevo aquí, nada fuera de lo común.
        child: Column(
          children: [Text(song.trackNumber.toString()), Text(song.title)],
        ),
      ),
    );
  }
}
