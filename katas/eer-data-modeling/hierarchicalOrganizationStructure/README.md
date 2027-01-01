# Hierarchical Organisation Structure
a. A group (Group-ID) has several companies (Comp-ID), whereas a company belongs to one group.

b. Companies are connected by a hierarchical structure; each subsidiary is assigned to exactly one company of the next higher hierarchy level, the parent company.

c. Each company has several plants (Plant-ID); a plant belongs to one company only.

d. A plant produces many items (Item-#). An item is only produced in one of the plants.


# Estructura gerarquica de una organización

a. Un grupo (Group-ID) tiene varias empresas (Comp-ID), mientras que una empresa pertenece a un solo grupo.
b. Las empresas están conectadas mediante una estructura jerárquica; cada filial está asignada exactamente a una empresa del siguiente nivel jerárquico superior, la empresa matriz.
c. Cada empresa tiene varias plantas (Plant-ID); una planta pertenece únicamente a una empresa.
d. Una planta produce muchos artículos (Item-#). Un artículo solo se produce en una de las plantas.



### Checklist de pruebas funcionales — Sales Department

Diseño: ingeniería inversa

Requerimientos > eer > tabla mínima > código
Requerimientos > Entidades > relaciones > restricciones > cardinalidades



REQUIERE UN GRAN ANÁLISIS EN PAPEL.
Funcionalidades agregadas
[] Método de pago stripe
[] Me gusta
[] shopping_cart
[] Registro de usuarios
[] Roles

Orden de desarrollo
[X] Tabla
[X] Primary Key > CONSTRAINT (nombre de la restricción) 
[X] Tablas que relacionan al final
[X] Atributos compartidos para relacionar
[X] Relaciones constrint fk_ (por_id)y referencia a la tabla (por_id)
[X] Restricciones

Tests
1.- Caminos felices
[] Meter datos en cada tabla para ver el estilo (C-PART, C-VIP, C-PUB, C-EMP)
[] Todas las tablas FUNCIONAN almacenan (inserción) datos válidos.
[] Las relaciones FUNCIONAN (insertar dato que apunta tambien a otra tabla)
[] Consultas JOIN funcionan (ver asignaciones completas, detectar elementos huerfanos)
2.- Prueba de bloqueo
[] PK duplicada se bloquea (insertar mismo id > debe fallar)
[] FK inexistente (dato que apunta a id de otra tabla inexistente > debe fallar)
[] Restriccíones adicionales como el unique > debe fallar
[] Restricción adicional not null > debe saltar
3.- Borrado y dependencias
[] Sin eliminación/actualización en cascada
[] ON DELETE/UPDATE CASCADE
*/