import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Definición de colores para el tema
  // SOLUCIÓN: Quitamos 'final' ya que el valor no es una constante
  // de tiempo de compilación y solo necesitamos que sea una variable de clase estática.
  static final Color primaryDarkGreen = Colors.green[800]!;
  static const Color accentAmber = Colors.amber;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Menú Lateral (Drawer) Moderno',
      theme: ThemeData(
        // Tema general para AppBars y elementos primarios
        primaryColor: primaryDarkGreen,
        appBarTheme: AppBarTheme(
          backgroundColor: primaryDarkGreen,
          foregroundColor: Colors.white,
          titleTextStyle: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: IconThemeData(color: primaryDarkGreen),
      ),
      home: const Home(),
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primaryDarkGreen = MyApp.primaryDarkGreen;
    const Color accentAmber = MyApp.accentAmber;

    return Scaffold(
      appBar: AppBar(title: const Text('Menú Lateral Estilizado')),

      // --- Diseño del Drawer Mejorado ---
      drawer: Drawer(
        child: Column(
          children: [
            // DrawerHeader con diseño moderno (Degradado y Avatar)
            Container(
              padding: const EdgeInsets.only(top: 50.0, bottom: 20.0),
              decoration: BoxDecoration(
                // Degradado suave en lugar de una imagen estática
                gradient: LinearGradient(
                  colors: [
                    primaryDarkGreen.withOpacity(0.9),
                    Colors.green.shade600!,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Column(
                  children: [
                    // Icono de Avatar
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: accentAmber,
                      child: Icon(
                        Icons.person_outline,
                        size: 40,
                        color: primaryDarkGreen,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Opciones del Usuario',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Lista de Opciones
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  ListTile(
                    title: const Text('Inicio'),
                    leading: Icon(
                      Icons.home,
                      color: primaryDarkGreen,
                    ), // Color para iconos
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Principal(),
                        ),
                      );
                    },
                    // Efecto visual al pasar el ratón (o tap)
                    hoverColor: primaryDarkGreen.withOpacity(0.1),
                  ),
                  ListTile(
                    title: const Text('Cuenta'),
                    leading: Icon(Icons.person, color: primaryDarkGreen),
                    onTap: () {
                      Navigator.pop(context);
                      // Añadir lógica de navegación aquí
                    },
                    hoverColor: primaryDarkGreen.withOpacity(0.1),
                  ),
                  ListTile(
                    title: const Text('Buscar'),
                    leading: Icon(Icons.search, color: primaryDarkGreen),
                    onTap: () {
                      Navigator.pop(context);
                      // Añadir lógica de navegación aquí
                    },
                    hoverColor: primaryDarkGreen.withOpacity(0.1),
                  ),
                  ListTile(
                    title: const Text('Ajustes'),
                    leading: Icon(Icons.settings, color: primaryDarkGreen),
                    onTap: () {
                      Navigator.pop(context);
                      // Añadir lógica de navegación aquí
                    },
                    hoverColor: primaryDarkGreen.withOpacity(0.1),
                  ),
                  const Divider(height: 10),
                  ListTile(
                    title: const Text(
                      'Salir',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                    leading: const Icon(
                      Icons.exit_to_app,
                      color: Colors.redAccent,
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      // Lógica de cerrar sesión
                    },
                    hoverColor: Colors.redAccent.withOpacity(0.1),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Center(
        child: Text(
          'Contenido Principal de la App',
          style: TextStyle(fontSize: 22, color: primaryDarkGreen),
        ),
      ),
    );
  }
}

class Principal extends StatelessWidget {
  const Principal({super.key});

  @override
  Widget build(BuildContext context) {
    // La AppBar usa el color primario del tema (verde oscuro)
    return Scaffold(
      appBar: AppBar(title: const Text('Página Principal')),
      body: Center(
        child: Text(
          '¡Bienvenido a la página principal!',
          style: TextStyle(fontSize: 18, color: MyApp.primaryDarkGreen),
        ),
      ),
    );
  }
}
