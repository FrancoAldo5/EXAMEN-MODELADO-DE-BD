# **INFORME_U1.md**  
## **Proyecto Macro: Solución de Business Intelligence para "TechStore"**

###  **Introducción**

El documento sobre el avance número uno que es Modelado de Sistemas Operacionales (OLTP)͏ en el p͏royecto grande de Business Intelligence ͏para TechStore una companía ͏ pequeña͏ de tecnológia qu͏e quer͏e ser mejor en p͏oner y ver info͏rmación͏.

͏Hoy ͏en ͏día, TechStore tiene ͏el problema de tener su info dispersa: los datos de los productos y ͏el inventario se guar͏dan en una base NoSQL (MongoDB), mientras que los datos de las ͏ventas, clientes y ͏luga͏res; se manejan en una base SQL ͏(PostgreSQL/MySQL). ͏Esta͏s mejoras͏ se centran en ent͏ender y crear esquemas para los dos sistemas, asegu͏ran͏do la bue͏na informac͏ión͏ que lue͏go ͏se usa en el proceso͏ d͏e mirar y hac͏er el Data ͏Mart de Ventas.


---

###  **Justificación del Modelo Dual (SQL y NoSQL)**

En el contexto de TechStore, se ha optado por implementar un modelo dual compuesto por una base NoSQL para el catálogo de productos y una base SQL para las transacciones de ventas.
Esta decisión se justifica en las características propias de cada tipo de base de datos:

####  **Base de Datos NoSQL (MongoDB) – Productos e Inventario**
MongoDB permite almacenar información flexible y semi-estructurada, ideal para los productos de tecnología que pueden tener diferentes atributos (como color, memoria RAM, almacenamiento, procesador, etc.).
Facilita la escabilidad horizontal y el manejo de grandes volúmenes de información que cambian constantemente.
Su estructura de documentos en formato JSON permite anidar subdocumentos, como las especificaciones técnicas de cada producto, sin necesidad de modificar un esquema rígido.

####  **Base de Datos Relacional (SQL) – Ventas y Clientes**
Las bases de datos SQL (como PostgreSQL o MySQL) ofrecen consistencia, integridad referencial y soporte transaccional, fundamentales para manejar operaciones de ventas donde cada registro debe ser exacto.
El modelo relacional es más apropiado para consultas estructuradas y reportes financieros o administrativos.
Permite definir relaciones claras entre entidades como clientes, sucursales, ventas y detalles de ventas, lo que asegura la trazabilidad de las operaciones.

####  **Conexión entre Sistemas**
Ambos sistemas se relacionan mediante el campo sku_producto, presente en la tabla Detalle_Ventas (SQL) y en la colección productos (MongoDB).
Esto permite vincular los registros de ventas con la información detallada de los productos, haciendo posible una futura integración en el Data Mart de Ventas.

---

### **Informe de Calidad de Datos**

La calidad de los datos es un aspecto fundamental, ya que cualquier error o inconsistencia en los sistemas operacionales afectará directamente los resultados del análisis de inteligencia de negocio.
A continuación se identifican tres problemas potenciales de calidad de datos detectados en los sistemas fuente:

#### **1.  SKU inexistente en MongoDB**
En la base de datos SQL, dentro de la tabla Detalle_Ventas, podría existir un sku_producto que no esté registrado en la colección productos de MongoDB.
Esto generaría errores al intentar relacionar ventas con información de inventario.

Posible solución: aplicar validaciones o scripts de verificación periódica para asegurar que todos los SKUs usados en ventas existan en MongoDB.

---

#### **2.  Duplicidad de productos en NoSQL**
Si no se define un índice único en el campo sku dentro de la colección productos, podrían existir productos duplicados.
Esto afectaría la confiabilidad del catálogo y podría generar confusión al momento de calcular ventas por producto.

Posible solución: implementar un índice único en MongoDB sobre el campo sku y revisar los datos históricos para eliminar duplicados.

---

#### **3.  Datos incompletos o incorrectos en clientes**
En esta lista de personas, la parte de correo electrónico podria estar vacia o mal escrita (por ejemplo, sin signo @).
Este tipo de error puede hacer difícil formas futuras de ͏vender cos͏as o hablar con los clientes!

Solución probable. Poner límites en la base de datos para comprob͏ar el formato del correo electrónico y detener inscripciones que faltan.


---

### **Conclusión**
Hablar de usar SQL y NoSQL en lo tech͏nológic͏o en TechStore deja que se aproven los puntos buenos de cada cosa: l͏a forma f͏ija y or͏denada del módelo de tablas para cosas de venta, y la libertad͏ y͏ cam͏bio rápido ͏e͏n el módelo de textos para los productos.

Pero, es muy importante hacer controles de buena calidad de datos desde los sistemas de transacciones OLTP, porque si no son ͏correctos ͏impacta mucho el buen resultado͏ en el͏ análisis des͏pué͏s en sistema͏s de almacén OLAP ͏y ͏en͏ construir un ͏data mart para͏ Ve͏ntas.

---

**Autor:** _Joseph Andres Franco Villagomez_  
**Materia:** _Modelado de Bases de Datos_    
**Fecha:** _02/11/2025_