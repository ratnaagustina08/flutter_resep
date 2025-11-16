import 'package:flutter/material.dart';
import 'package:week2_if5a/controller/recipeController.dart';
import 'package:week2_if5a/model/recipe.dart';
import 'package:week2_if5a/view/itembasket.dart';
import 'widged/expandable_text.dart';
import 'package:week2_if5a/view/detail_recipe_screen.dart';

class BasketScreen extends StatefulWidget {
  final RecipeController recipeController;
  const BasketScreen({super.key, required this.recipeController});

  @override
  State<BasketScreen> createState() => _BasketScreenState();
}

class _BasketScreenState extends State<BasketScreen> {
  List<Recipe> recipes = [];

  @override
  void initState() {
    super.initState();
    recipes = widget.recipeController.getAllrecipes();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Basket"),
      ),
      body: ListView(
        shrinkWrap: true,
        children: widgetRecipe(recipes),
      ),
    );
  }

  List<Widget> widgetRecipe(List<Recipe> recipes) {
    List<Widget> list = [];

    for (var recipe in recipes) {
      list.add(
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailRecipeScreen(recipe: recipe),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade200,
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      recipe.name,
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.black54,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  SizedBox(
                    height: 300,
                    child: Image.network(
                      recipe.urlPhoto,
                      height: 200,
                      fit: BoxFit.fitWidth,
                    ),
                  ),

                  // ============ EXPANDABLE TEXT ============
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: ExpandableText(
                      text: recipe.description,
                      trimLength: 150,
                      style: TextStyle(fontSize: 16, color: Colors.black45),
                      textAlign: TextAlign.center,
                      onReadMore: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                DetailRecipeScreen(recipe: recipe),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return list;
  }
}
