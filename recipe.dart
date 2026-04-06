import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RecipePage(),
    );
  }
}

class RecipePage extends StatefulWidget {
  @override
  _RecipePageState createState() => _RecipePageState();
}

class _RecipePageState extends State<RecipePage> {
  List<Map<String, String>> recipes = [];

  TextEditingController nameController = TextEditingController();
  TextEditingController ingredientsController = TextEditingController();
  TextEditingController stepsController = TextEditingController();

  void addRecipe() {
    if (nameController.text.isEmpty ||
        ingredientsController.text.isEmpty ||
        stepsController.text.isEmpty) return;

    setState(() {
      recipes.add({
        "name": nameController.text,
        "ingredients": ingredientsController.text,
        "steps": stepsController.text,
      });

      nameController.clear();
      ingredientsController.clear();
      stepsController.clear();
    });
  }

  void editRecipe(int index) {
    nameController.text = recipes[index]["name"]!;
    ingredientsController.text = recipes[index]["ingredients"]!;
    stepsController.text = recipes[index]["steps"]!;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Edit Recipe"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(controller: nameController),
                TextField(controller: ingredientsController),
                TextField(controller: stepsController),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  recipes[index] = {
                    "name": nameController.text,
                    "ingredients": ingredientsController.text,
                    "steps": stepsController.text,
                  };
                });
                Navigator.pop(context);
              },
              child: Text("Update"),
            )
          ],
        );
      },
    );
  }

  void viewRecipe(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(recipes[index]["name"]!),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Ingredients:\n${recipes[index]["ingredients"]}"),
              SizedBox(height: 10),
              Text("Steps:\n${recipes[index]["steps"]}"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Close"),
            )
          ],
        );
      },
    );
  }

  void deleteRecipe(int index) {
    setState(() {
      recipes.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Recipe App"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Recipe Name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: ingredientsController,
              decoration: InputDecoration(
                labelText: "Ingredients",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: stepsController,
              decoration: InputDecoration(
                labelText: "Steps",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: addRecipe,
              child: Text("Add Recipe"),
            ),
            SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: recipes.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(recipes[index]["name"]!),
                      onTap: () => viewRecipe(index),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit),
                            onPressed: () => editRecipe(index),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete),
                            onPressed: () => deleteRecipe(index),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}