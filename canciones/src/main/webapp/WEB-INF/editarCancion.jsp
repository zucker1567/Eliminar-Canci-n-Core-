<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- PREFIJO NECESARIO PARA ENLZAR EL FOMULARIO CON EL MODELO DE DOMINIO EN LA CLASE DE MODELO DE DOMINIO -->
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ page isErrorPage="true" %>  <!-- etiqueta para cargar contenido -->

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nueva Canciones</title>
    <link rel="stylesheet" href="/css/estilos.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
</head>
<body>
    
    <div class="row">
        <h1 class="col-8">Editar pelicula</h1>
        <nav class="col-4">
            
            <a href="/canciones">Ver Canciones</a>
        </nav>
    </div>                                    
    <form:form action="/canciones/procesa/editar/${cancion.id}" method="post" modelAttribute="cancion"><!-- va el var de canciones.jsp como modelattribute -->
        <input type="hidden" name="_method" value="put">
        <div>
            <form:label path="titulo">
                Titulo:
            </form:label>
            <form:input path="titulo" type="text" />
            <form:errors path="titulo"/>
        </div>
        <div>
            <form:label path="artista">
                Artista:
            </form:label>
            <form:input path="artista" type="text" />
            <form:errors path="artista"/>
        </div>
        <div>
            <form:label path="album">
                Album:
            </form:label>
            <form:input path="album" type="text" />
            <form:errors path="album"/>
        </div>
        <div>
            <form:label path="genero">
                Genero:
            </form:label>
            <form:input path="genero" type="text" />
            <form:errors path="genero"/>
        </div>
        <div>
            <form:label path="idioma">
                Idioma:
            </form:label>
            <form:input path="idioma" type="text" />
            <form:errors path="idioma"/>
        </div>
        <div>
            <form:label path="anio">
                Año:
            </form:label>
            <form:input path="anio" type="date" />
            <form:errors path="anio"/>
        </div>
        <button>
            Agregar
        </button>
    </form:form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
</body>
</html>