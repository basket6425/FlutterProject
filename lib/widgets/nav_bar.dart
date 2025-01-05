import 'package:flutter/material.dart';

List<Widget> buildNavBarActions(BuildContext context) {
  return [
    Expanded(
      child: TextButton(
        onPressed: () => Navigator.pushReplacementNamed(context, '/'),
        child: const Center(
          child: Text(
            'Accueil',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    ),
    Expanded(
      child: TextButton(
        onPressed: () => Navigator.pushReplacementNamed(context, '/gallery'),
        child: const Center(
          child: Text(
            'Galerie photos',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    ),
    Expanded(
      child: TextButton(
        onPressed: () => Navigator.pushReplacementNamed(context, '/events'),
        child: const Center(
          child: Text(
            'Événements',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    ),
    Expanded(
      child: TextButton(
        onPressed: () => Navigator.pushReplacementNamed(context, '/photographer'),
        child: const Center(
          child: Text(
            'Photographe',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    ),
    Expanded(
      child: TextButton(
        onPressed: () => Navigator.pushReplacementNamed(context, '/quiz'),
        child: const Center(
          child: Text(
            'Quizz',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    ),
    Expanded(
      child: TextButton(
        onPressed: () => Navigator.pushReplacementNamed(context, '/capturePhoto'),
        child: const Center(
          child: Text(
            'Capture',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    ),
    Expanded(
      child: TextButton(
        onPressed: () => Navigator.pushReplacementNamed(context, '/contact'),
        child: const Center(
          child: Text(
            'Contact',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    ),
  ];
}

Drawer buildDrawer(BuildContext context) {
  return Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        DrawerHeader(
          decoration: BoxDecoration(
             image: DecorationImage(
               image: AssetImage('assets/images/oiseau1.webp'),
               fit: BoxFit.cover,
             ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
          ),
        ),
        ListTile(
          title: const Text('Accueil'),
          onTap: () => Navigator.pushReplacementNamed(context, '/'),
        ),
        ListTile(
          title: const Text('Galerie photos'),
          onTap: () => Navigator.pushReplacementNamed(context, '/gallery'),
        ),
        ListTile(
          title: const Text('Événements'),
          onTap: () => Navigator.pushReplacementNamed(context, '/events'),
        ),
        ListTile(
          title: const Text('Photographe'),
          onTap: () => Navigator.pushReplacementNamed(context, '/photographer'),
        ),
        ListTile(
          title: const Text('Quizz'),
          onTap: () => Navigator.pushReplacementNamed(context, '/quiz'),
        ),
        ListTile(
          title: const Text('Capture'),
          onTap: () => Navigator.pushReplacementNamed(context, '/capturePhoto'),
        ),
        ListTile(
          title: const Text('Contact'),
          onTap: () => Navigator.pushReplacementNamed(context, '/contact'),
        ),
      ],
    ),
  );
}
