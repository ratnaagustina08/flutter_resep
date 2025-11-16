import 'package:flutter/material.dart';
import 'package:week2_if5a/model/recipe.dart';

class DetailRecipeScreen extends StatefulWidget {
  final Recipe recipe;

  const DetailRecipeScreen({super.key, required this.recipe});

  @override
  State<DetailRecipeScreen> createState() => _DetailRecipeScreenState();
}

class _DetailRecipeScreenState extends State<DetailRecipeScreen> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Resep"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            
            // ==== JUDUL ====
            Text(
              widget.recipe.name,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 20),

            // ==== GAMBAR ====
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                widget.recipe.urlPhoto,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(height: 20),

            // ==== DESKRIPSI + READ MORE ====
            Text(
              expanded
                  ? widget.recipe.description
                  : widget.recipe.description.length > 150
                      ? widget.recipe.description.substring(0, 150) + "..."
                      : widget.recipe.description,
              style: TextStyle(fontSize: 16, height: 1.5),
              textAlign: TextAlign.center,
            ),

            TextButton(
              onPressed: () {
                setState(() => expanded = !expanded);
              },
              child: Text(
                expanded ? "Read less" : "Read more",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
