defmodule Libro do
  # datos del libro
  defstruct [:titulo, :autor, :isbn]
end

defmodule Nodo do
  # cada nodo del arbol
  defstruct [:libro, :izquierdo, :derecho]
end

defmodule BST do

  # insertar libro en el arbol

  # si no hay nada, creo nodo
  def insertar(nil, libro) do
    %Nodo{libro: libro, izquierdo: nil, derecho: nil}
  end

  # si es menor, va a la izquierda
  def insertar(nodo, libro) when libro.isbn < nodo.libro.isbn do
    %{nodo | izquierdo: insertar(nodo.izquierdo, libro)}
  end

  # si es mayor, va a la derecha
  def insertar(nodo, libro) when libro.isbn > nodo.libro.isbn do
    %{nodo | derecho: insertar(nodo.derecho, libro)}
  end

  # si es igual, reemplazo
  def insertar(nodo, libro) when libro.isbn == nodo.libro.isbn do
    %{nodo | libro: libro}
  end

  # -------------------------

  # buscar libro por isbn

  def buscar(nil, _isbn) do
    {:error, :no_encontrado}
  end

  def buscar(nodo, isbn) when nodo.libro.isbn == isbn do
    {:ok, nodo.libro}
  end

  def buscar(nodo, isbn) when isbn < nodo.libro.isbn do
    buscar(nodo.izquierdo, isbn)
  end

  def buscar(nodo, isbn) when isbn > nodo.libro.isbn do
    buscar(nodo.derecho, isbn)
  end

  # -------------------------

  # recorrido inorden (queda ordenado)

  def inorden(nil), do: []

  def inorden(nodo) do
    inorden(nodo.izquierdo) ++ [nodo.libro] ++ inorden(nodo.derecho)
  end

  # -------------------------

  # contar nodos

  def contar(nil), do: 0

  def contar(nodo) do
    1 + contar(nodo.izquierdo) + contar(nodo.derecho)
  end

  # -------------------------

  # altura del arbol

  def altura(nil), do: 0

  def altura(nodo) do
    1 + max(altura(nodo.izquierdo), altura(nodo.derecho))
  end

  # -------------------------

  # eliminar (lo mas complicado)

  def eliminar(nil, _isbn), do: nil

  def eliminar(nodo, isbn) when isbn < nodo.libro.isbn do
    %{nodo | izquierdo: eliminar(nodo.izquierdo, isbn)}
  end

  def eliminar(nodo, isbn) when isbn > nodo.libro.isbn do
    %{nodo | derecho: eliminar(nodo.derecho, isbn)}
  end

  def eliminar(nodo, _isbn) do
    cond do
      # sin hijos
      nodo.izquierdo == nil and nodo.derecho == nil ->
        nil

      # solo derecha
      nodo.izquierdo == nil ->
        nodo.derecho

      # solo izquierda
      nodo.derecho == nil ->
        nodo.izquierdo

      # dos hijos
      true ->
        sucesor = minimo(nodo.derecho)
        %{nodo | libro: sucesor, derecho: eliminar(nodo.derecho, sucesor.isbn)}
    end
  end

  # buscar el menor (para eliminar)
  def minimo(nodo) do
    case nodo.izquierdo do
      nil -> nodo.libro
      _ -> minimo(nodo.izquierdo)
    end
  end

end
