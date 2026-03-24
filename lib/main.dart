import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dario´s Buildings (Manual)',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF1F4F8), // Color de fondo gris claro
      ),
      home: const BuildingsPage(),
    );
  }
}

class BuildingsPage extends StatelessWidget {
  const BuildingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // =========================================================================
    // === SECCIÓN PARA PEGAR TUS ENLACES "RAW" DE GITHUB ===
    // Reemplaza los textos 'PEGA_AQUI_TU_ENLACE_RAW_GITHUB_X.jpg'
    // por tus enlaces reales. Asegúrate de que empiecen por
    // https://raw.githubusercontent.com/...
    // =========================================================================
    final List<Map<String, dynamic>> misProyectosManuales = [
      {
        'title': 'Proy_1',
        'status': 'Estado completado',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/proy_1.jpg',
      },
      {
        'title': 'Proy_2',
        'status': 'Estado completado',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/proy_2.jpg',
      },
      {
        'title': 'Proy_3',
        'status': 'Estado completado',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/proy_4.PNG',
      },
      {
        'title': 'Proy_4',
        'status': 'Estado completado',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/proy_5.jpg',
      },
      {
        'title': 'Proy_5',
        'status': 'Estado completado',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/proy_3.jpg',
      },
      {
        'title': 'Proy_6',
        'status': 'Estado completado',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/proy_6.jpg',
      },
      {
        'title': 'Proy_7',
        'status': 'Estado completado',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/proy_7.PNG',
      },
      {
        'title': 'Proy_8',
        'status': 'Estado completado',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/proy_8.jpg',
      },
      {
        'title': 'Proy_9',
        'status': 'Estado completado',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/proy_9.jpeg',
      },
      {
        'title': 'Proy_10',
        'status': 'Estado completado',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/proy_10.jpg',
      },
      {
        'title': 'Proy_11',
        'status': 'Estado completado',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/Proy_11.jpg',
      },
      {
        'title': 'Proy_12',
        'status': 'Estado completado',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/proy_12.jfif',
      },
      {
        'title': 'Proy_13',
        'status': 'Estado completado',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/proy_13.jpeg',
      },
      {
        'title': 'Proy_14',
        'status': 'Estado completado',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/dariorojas0335/images_examen/refs/heads/main/proy_14.jfif',
      },
    ];
    // =========================================================================

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF689F38), // Verde similar
        elevation: 0,
        title: const Text(
          'Dario´s Buildings',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: GridView.builder(
          // Usamos la longitud de la lista manual
          itemCount: misProyectosManuales.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16.0,
            mainAxisSpacing: 16.0,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) {
            final proyecto = misProyectosManuales[index];
            return ProjectCard(
              title: proyecto['title'],
              status: proyecto['status'],
              rating: proyecto['rating'],
              imageUrl: proyecto['imageUrl'],
            );
          },
        ),
      ),
    );
  }
}

// Widget de Tarjeta Reutilizable (igual que el anterior)
class ProjectCard extends StatelessWidget {
  final String title;
  final String status;
  final int rating;
  final String imageUrl;

  const ProjectCard({
    Key? key,
    required this.title,
    required this.status,
    required this.rating,
    required this.imageUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              // Image.network cargará la imagen desde tu enlace Raw
              child: Image.network(
                imageUrl,
                width: double.infinity,
                fit: BoxFit.cover,
                // Agregué un placeholder para cuando esté cargando o el enlace falle
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.broken_image, color: Colors.grey, size: 40,),
                    alignment: Alignment.center,
                  );
                },
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    color: Colors.grey[100],
                    child: const Center(child: CircularProgressIndicator(strokeWidth: 2,)),
                  );
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  status,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF7A7A7A),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: List.generate(
                    rating,
                    (index) => const Icon(
                      Icons.star,
                      size: 16,
                      color: Color(0xFFFFC107),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}