# myapp

A new Flutter project.

## Promt
Actúa como un desarrollador Senior de Flutter. Genera un archivo main.dart completo siguiendo estas especificaciones técnicas:

1. Estructura de Datos (14 Ítems):
Crea una lista estática de 14 objetos que contenga los nombres de los negocios y sus URLs de imagen exactas de GitHub Raw:

McDonald's: https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes_exam/refs/heads/main/donals.jfif

Little Caesars: https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/little-ca.PNG

Sushi Roll: https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/sushi.jfif

Starbucks: https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/starbuck.jfif

KFC: https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/kfc.jpg

Subway: https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/subway.jfif

Burger King: https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/burguerking.jfif

Pizza Hut: https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/pizzahut.jfif

Domino's: https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/dominos.jfif

Taco Bell: https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/tacobell.jfif

Dairy Queen: https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/dairyqueen.jfif

Chili's: https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/Chili.jfif

Applebee's: https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/Applebee.jfif

Panda Express: https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/pandaexpres.jfif

2. Header (AppBar) Multicolor:

El AppBar debe tener un título centrado en negrita y color blanco.

Usa flexibleSpace con un Container y un LinearGradient que vaya de izquierda a derecha (centerLeft a centerRight).

Los colores del degradado deben ser: Amarillo, Naranja, Rojo y Rosa.

3. Layout Responsivo (Mobile & Web):

Usa un GridView.builder envuelto en un Center y un ConstrainedBox con un maxWidth de 1000px para evitar deformaciones en Web.

Lógica de columnas: Si el ancho de pantalla es mayor a 600px, mostrar 4 columnas; de lo contrario, mostrar 2 columnas (7 filas en total).

El childAspectRatio debe ser aproximado a 0.72 para que las tarjetas no corten el texto inferior.

4. Diseño de la Tarjeta (Card):

Imagen: Debe estar en un Expanded con ClipRRect (border 15px arriba) y usar BoxFit.cover para que todas las fotos tengan el mismo tamaño uniforme.

Información (3 niveles): >    1. Título del negocio en negrita.
2. Subtítulo: "Restaurante • 15-25 min" en color gris.
3. Fila de 5 estrellas naranjas (Icons.star) de tamaño 12px.

Estética: Fondo de tarjeta blanco, bordes redondeados de 15px y una sombra sutil usando .withAlpha(20).

5. Estándares de Código:

El fondo del Scaffold debe ser gris claro (#F5F5F5).

Asegúrate de que no existan variables sin definir y que el código sea compatible con Material 3.

## imagenes

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
