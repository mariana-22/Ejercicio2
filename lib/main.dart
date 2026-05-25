import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home:ConfirmarAsistencia(),
    );
  }
}

class Contador extends StatefulWidget {
  const Contador({super.key});

  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  int contador = 0;

  void incrementar() {
    setState(() {
      contador++;
    });
  }

  void decrementar() {
    setState(() {
      contador--;
    });
  }

  void resetar() {
    setState(() {
      contador = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("contador"), backgroundColor: Colors.blue),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'puntaje final $contador',
              style: TextStyle(
                color: Colors.blue,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: incrementar,
                  child: Text('Incrementar'),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: decrementar,
                  child: Text('Decrementar'),
                ),
                SizedBox(width: 20),
                ElevatedButton(onPressed: resetar, child: Text('Resetar')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class MensajeMotivacional extends StatefulWidget {
  const MensajeMotivacional({super.key});

  @override
  State<MensajeMotivacional> createState() => _MensajeMotivacionalState();
}

class _MensajeMotivacionalState extends State<MensajeMotivacional> {
  String mensaje = "¡Sigue adelante!";
  void cambiarMensaje() {
    setState(() {
      mensaje = "¡Eres increíble!";
    });
  }

  void vasMuyBien() {
    setState(() {
      mensaje = "¡Vas muy bien!";
    });
  }

  void noTeRindas() {
    setState(() {
      mensaje = "¡No te rindas!";
    });
  }

  void CadaErrorEsUnaOportunidad() {
    setState(() {
      mensaje = "¡Cada error es una oportunidad!";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mensaje mootivacional"),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              mensaje,
              style: TextStyle(
                color: Colors.green,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: cambiarMensaje,
              child: Text('Cambiar Mensaje'),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: vasMuyBien, child: Text('Vas Muy Bien')),
            SizedBox(height: 20),
            ElevatedButton(onPressed: noTeRindas, child: Text('No te rindas')),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: CadaErrorEsUnaOportunidad,
              child: Text('Cada error es una oportunidad'),
            ),
          ],
        ),
      ),
    );
  }
}

class Tarjeta extends StatefulWidget {
  const Tarjeta({super.key});

  @override
  State<Tarjeta> createState() => _TarjetaState();
}

class _TarjetaState extends State<Tarjeta> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class Caja extends StatefulWidget {
  const Caja({super.key});

  @override
  State<Caja> createState() => _CajaState();
}

class _CajaState extends State<Caja> {
  Color colorCard = Colors.blue;
  String nombreColor = 'Azul';

  void cambiarRojo() {
    setState(() {
      colorCard = Colors.red;
      nombreColor = 'Rojo';
    });
  }

  void cambiarVerde() {
    setState(() {
      colorCard = Colors.green;
      nombreColor = 'Verde';
    });
  }

  void cambiarAmarillo() {
    setState(() {
      colorCard = Colors.yellow;
      nombreColor = 'Amarillo';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Card de colores')),

      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Card(
              color: colorCard,
              elevation: 10,

              child: SizedBox(
                width: 220,
                height: 220,

                child: Center(
                  child: Text(
                    nombreColor,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 20),

            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(
                  onPressed: cambiarAmarillo,
                  child: Text('Amarillo'),
                ),

                SizedBox(width: 8),

                ElevatedButton(onPressed: cambiarRojo, child: Text('Rojo')),

                SizedBox(width: 8),

                ElevatedButton(onPressed: cambiarVerde, child: Text('Verde')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class InformacionFlutter extends StatefulWidget {
  const InformacionFlutter({super.key});

  @override
  State<InformacionFlutter> createState() => _InformacionFlutterState();
}

class _InformacionFlutterState extends State<InformacionFlutter> {
  bool mostrarTexto = false;

  void cambiarEstado() {
    setState(() {
      mostrarTexto = !mostrarTexto;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Información de Flutter'),
        backgroundColor: Colors.blue,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '¿Qué es Flutter?',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: cambiarEstado,

              child: Text(
                mostrarTexto ? 'Ocultar información' : 'Mostrar información',
              ),
            ),

            SizedBox(height: 20),

            if (mostrarTexto)
              Card(
                elevation: 8,
                margin: EdgeInsets.all(20),

                child: Padding(
                  padding: EdgeInsets.all(16),

                  child: Text(
                    'Flutter es un framework de Google que permite crear aplicaciones móviles, web y de escritorio usando un solo código.',
                    style: TextStyle(fontSize: 18),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}



class Formulario extends StatefulWidget {
  const Formulario({super.key});

  @override
  State<Formulario> createState() => _FormularioState();
}

class _FormularioState extends State<Formulario> {
  final TextEditingController _nombreController = TextEditingController();

  final TextEditingController _programaController = TextEditingController();

  final TextEditingController _ciudadController = TextEditingController();

  String informacion = '';

  void mostrarInformacion() {
    setState(() {
      informacion =
          'Hola, ${_nombreController.text}. '
          'Estudias ${_programaController.text} '
          'y vives en ${_ciudadController.text}.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Formulario'), backgroundColor: Colors.blue),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: _nombreController,

              decoration: InputDecoration(
                labelText: 'Nombre',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: _programaController,

              decoration: InputDecoration(
                labelText: 'Programa',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: _ciudadController,

              decoration: InputDecoration(
                labelText: 'Ciudad',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 25),

            ElevatedButton(
              onPressed: mostrarInformacion,
              child: Text('Mostrar información'),
            ),

            SizedBox(height: 25),

            Card(
              elevation: 8,

              child: Padding(
                padding: EdgeInsets.all(16),

                child: Text(
                  informacion,
                  style: TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
//Ejercicio 6

class ConfirmarAsistencia extends StatefulWidget {
 const ConfirmarAsistencia({super.key});

  @override
  State<ConfirmarAsistencia> createState() =>
      _ConfirmarAsistenciaState();
}

class _ConfirmarAsistenciaState
    extends State<ConfirmarAsistencia> {

  bool asistencia = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirmar asistencia'),
        backgroundColor: Colors.indigo,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            CheckboxListTile(
              title: const Text('Asistir al evento'),
              subtitle: const Text('Marca para confirmar'),
              value: asistencia,

              onChanged: (value) {
                setState(() {
                  asistencia = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            Text(
              asistencia
                  ? 'Asistencia confirmada'
                  : 'Asistencia pendiente',

              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}