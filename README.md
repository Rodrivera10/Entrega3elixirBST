BST de Libros en Elixir

Este proyecto implementa un sistema simple para gestionar libros utilizando un Árbol Binario de Búsqueda (BST) en Elixir.
La idea principal es organizar libros por su ISBN, lo que permite hacer búsquedas más rápidas comparado con usar listas.

--¿Qué hace el programa?

Permite:
Insertar libros en el árbol
Buscar libros por ISBN
Mostrar los libros ordenados automáticamente
Contar cuántos libros hay
Ver la altura del árbol
Eliminar libros

--Estructura del código

Se utilizan tres módulos principales:

Libro
Representa un libro:
%Libro{titulo: "", autor: "", isbn: 0}
Nodo

Representa un nodo del árbol:
Guarda un libro
Tiene referencia a izquierda y derecha
BST

Contiene toda la lógica:
insertar
buscar
inorden
eliminar
funciones auxiliares

--Cómo funciona el árbol
El árbol se organiza así:

ISBN menor → izquierda
ISBN mayor → derecha

Ejemplo:

    700
   /
100
   \
   500

--Cómo ejecutar
1. Abrir el proyecto

En la terminal:

iex -S mix
2. Crear libros
l1 = %Libro{titulo: "1984", autor: "Orwell", isbn: 700}
l2 = %Libro{titulo: "Don Quijote", autor: "Cervantes", isbn: 100}
l3 = %Libro{titulo: "Harry Potter", autor: "Rowling", isbn: 400}
l4 = %Libro{titulo: "El Principito", autor: "Exupéry", isbn: 500}
3. Crear árbol e insertar
arbol = nil

arbol = BST.insertar(arbol, l1)
arbol = BST.insertar(arbol, l2)
arbol = BST.insertar(arbol, l3)
arbol = BST.insertar(arbol, l4)

--Buscar un libro
BST.buscar(arbol, 400)

Resultado:
{:ok, %Libro{...}}

--Recorrido inorden (ordenado)
BST.inorden(arbol)

Devuelve los libros ordenados por ISBN.

--Eliminar un libro
arbol = BST.eliminar(arbol, 400)

-- Ventajas de usar BST
Búsqueda más rápida que listas
Inserción eficiente
Orden automático sin necesidad de ordenar manualmente
