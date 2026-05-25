#!/bin/bash
# Detener y eliminar el contenedor si ya existe (para evitar errores en Jenkins)
docker stop app-contenedor || true
docker rm app-contenedor || true

# Construir la imagen de Docker
docker build -t app-muestra .

# Ejecutar el contenedor mapeando el puerto interno 8080 al puerto externo 9999
docker run -t -d -p 9999:8080 --name app-contenedor app-muestra
