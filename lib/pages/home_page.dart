
import 'package:flutter/material.dart';
import '../app_info.dart';
import '../models/photo.dart';
import '../services/services.dart';
import 'detail_photo_page.dart';
import 'form_photo_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Stream<List<Photo>> _stream;

  @override
  void initState() {
    super.initState();
    _stream = photoService.streamPhotos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(appTitle),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Tambah foto',
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const FormPhotoPage(),
          ),
        ),
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<Photo>>(
        stream: _stream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text('Gagal memuat data:\n${snapshot.error}'),
            );
          }

          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final foto = snapshot.data!;

          if (foto.isEmpty) {
            return const Center(
              child: Text('Belum ada foto'),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.8,
            ),
            itemCount: foto.length,
            itemBuilder: (context, i) => _kartu(foto[i]),
          );
        },
      ),
    );
  }

  Widget _kartu(Photo photo) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailPhotoPage(photo: photo),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Image.network(
                photo.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                const Center(
                  child: Icon(Icons.broken_image),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                photo.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
