# Sales Department
a. A sales department (SDept-#) is uniquely assigned to a customer characteristics (Cust-#), an article characteristics (Art-#) and a sales channel (Sch-#).


## Departamento de ventas
a. Un departamento de ventas (SDept-#) se asigna de forma **única** a una característica de cliente (Cust-#), una característica de artículo (Art-#) y un canal de ventas (Sch-#).


# Diseño de la base de datos
## Orden de construcción
[X] Tabla
[X] Primary Key > CONSTRAINT (nombre de la restricción) 
[X] Tablas que relacionan al final
[X] Atributos compartidos para relacionar
[X] Relaciones constrint fk_ (por_id)y referencia a la tabla (por_id)
[X] Restricciones

## Test realizados
1. Caminos felices
[X] Meter datos en cada tabla para ver el estilo (C-PART, C-VIP, C-PUB, C-EMP)
[x] Todas las tablas FUNCIONAN almacenan (inserción) datos válidos.
[x] Las relaciones FUNCIONAN (insertar dato que apunta tambien a otra tabla)
[X] Consultas JOIN funcionan (ver asignaciones completas, detectar elementos huerfanos)
2. Prueba de bloqueo
[X] PK duplicada se bloquea (insertar mismo id > debe fallar)
[X] FK inexistente (dato que apunta a id de otra tabla inexistente > debe fallar)
[X] Restriccíones adicionales como el unique > debe fallar
[X] Restricción adicional not null > debe saltar
3. Borrado y dependencias
[X] Sin eliminación/actualización en cascada
[] ON DELETE/UPDATE CASCADE