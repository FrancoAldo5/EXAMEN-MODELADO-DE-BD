# Informe: Implementación de la Base de Datos para GastroApp

## Introducción
El objetivo de este examen es diseñar e implementar una base de datos para "GastroApp", una aplicación de gestión de menús de restaurante. Se requiere modelar datos estructurados (categorías) usando una base de datos relacional (SQL) y datos flexibles (platos) usando una base de datos NoSQL. A continuación, se detalla el proceso paso a paso, incluyendo la justificación de la arquitectura y capturas de pantalla ilustrativas.

## Paso 1: Modelado Relacional (SQL) - Tabla Categorias
El primer paso fue crear la tabla Categorias en SQL para almacenar las categorías del menú Entradas, Platos Fuertes, Bebidas. Estas categorías son estructuradas y no requieren flexibilidad, lo que las hace ideales para un modelo relacional. El archivo 1_schema_sql.sql contiene:

- Creación de la tabla Categorias con id_categoria (clave primaria, INT) y nombre_categoria.
- Inserción de tres categorías: Entradas, Platos Fuertes, Bebidas. 
![alt text](image.png)

## Paso 2: Modelado NoSQL (MongoDB) - Colección Platos
El segundo paso fue diseñar la colección platos en MongoDB, que almacena los ítems del menú con atributos flexibles ej. tamano_ml para bebidas, alergenos para platos fuerTE. El archivo operaciones_mongo.mongodb incluye:

1. **Creación de la colección con validación de esquema**: Se definió un $jsonSchema que obliga a incluir nombre_plato (string), precio (número, mínimo 0) e id_categoria (número), permitiendo campos opcionales como es_alcoholica, tamano_ml, alergenos y es_vegano. La propiedad additionalProperties: false` asegura que no se añadan campos no definidos.
![alt text](image-1.png)

2. **Inserción de documentos**:
   - Bebida 1 ("Cerveza Artesanal"): Incluye es_alcoholica: true y tamano_ml: 330.
   - Plato Fuerte ("Hamburguesa Clásica"): Incluye alergenos: ["gluten", "lactosa"].
   - Bebida 2 ("Jugo de Naranja"): Incluye es_alcoholica: false y tamano_ml: 350.
![alt text](image-4.png)

3. **Actualización**: Se incrementó el precio de "Cerveza Artesanal" en 0.50 usando $inc.
![alt text](image-2.png)

4. **Consulta**: Se recuperaron los platos con es_alcoholica existente y precio menor a 5.00, proyectando solo los campos relevantes.
![alt text](image-3.png)


## Paso 3: Justificación de la Arquitectura
**¿Por qué fue una buena decisión de arquitectura usar MongoDB para los platos en lugar de seguir usando SQL?** 
La decisión de usar MongoDB para los platos es adecuada debido a la naturaleza flexible y heterogénea de los datos. Los platos tienen atributos variables: las bebidas requieren tamano_m y es_alcoholica, los platos fuertes necesitan alergenos, y los postres podrían incluir es_vegano. En un modelo relacional, esto requeriría múltiples tablas o columnas nulas, complicando el diseño y las consultas. MongoDB permite almacenar documentos con estructuras diferentes en la misma colección, facilitando la adición de nuevos atributos sin modificar el esquema. Además, la validación de $jsonSchema garantiza consistencia en los campos obligatorios, combinando flexibilidad con control.

Por otro lado, las categorías son fijas y estructuradas, con solo dos atributos (id_categoria y nombre_categoria). Un modelo relacional como SQL es ideal para este caso, ya que asegura integridad referencial y simplicidad en las consultas. La combinación de SQL para datos estructurados y MongoDB para datos flexibles optimiza la escalabilidad y mantenimiento de GastroApp.

## Conclusión
La implementación cumple con los requisitos del enunciado, utilizando SQL para las categorías y MongoDB para los platos. Las capturas de pantalla ilustran el proceso, y la justificación destaca la idoneidad de la arquitectura híbrida. Los archivos generados están listos para ser empaquetados en el zip correspondiente.
