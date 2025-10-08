<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page import="java.util.*, java.text.*" %>



<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Detalle de Cancion</title>
	<link rel="stylesheet" href="/css/estilos.css">
	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
</head>
<body>
    <h1> Detalle de ${cancion.titulo} </h1>
		<ul>
			<li>Artista: ${cancion.artista} </li>
			<li>Album: ${cancion.album} </li>
			<li>Genero: ${cancion.genero} </li>
			<li>Idioma: ${cancion.idioma} </li>
		</ul>

		
        <a href="/canciones/formulario/editar/${cancion.id}">Editar</a>
                
		<a href="/canciones">Volver a la lista de canciones</a>

		<form action="/eliminar/cancion/${cancion.id}" method="POST" >
			<input type="hidden" name="_method" value="DELETE"/>
			<button class="btn btn-danger">
				eliminar
			</button>
		</form>
		<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
</body>
</html>