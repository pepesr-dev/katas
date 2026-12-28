# Descarga la imagen oficial
FROM container-registry.oracle.com/database/free:latest

#Copia los script sql que se cargarán al inicio de la primera ejecución
COPY ./init /container-entrypoint-initdb.d/
