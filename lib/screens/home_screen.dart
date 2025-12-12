import 'package:flutter/material.dart';

import 'breed_list_screen.dart';
import 'tinder_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Кототиндер'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Тиндер', icon: Icon(Icons.pets_outlined)),
              Tab(text: 'Породы', icon: Icon(Icons.list_alt)),
            ],
          ),
        ),
        body: const TabBarView(children: [TinderScreen(), BreedListScreen()]),
      ),
    );
  }
}
