# 🛒 Sistema de Gestión de Ventas e Inventario

### 1. Descripción del proyecto

* **Qué sistema modelaron:**
  Un sistema relacional diseñado para el control de ventas de una tienda tecnológica. Permite registrar el catálogo de productos con sus precios, almacenar los datos de contacto de los clientes y hacer un seguimiento detallado de cada transacción a través de un historial de ventas con sus respectivas cantidades.
* **Qué problema resuelve:**
  Elimina el desorden de llevar registros manuales o en planillas de cálculo propensas a errores de duplicidad. Resuelve la falta de visibilidad comercial al centralizar la información, permitiendo conocer de forma exacta qué productos se venden más, qué clientes compran con mayor frecuencia y cuál es el valor real de los ingresos de la tienda.

### 2. Tecnologías utilizadas

* **PostgreSQL:** Motor de base de datos relacional robusto para garantizar la integridad referencial, llaves foráneas y restricciones de los datos.
* **SQL:** Lenguaje estructurado de consultas utilizado para el diseño del esquema, la inserción de datos semilla y la generación de reportes analíticos de negocio.

### 3. Instrucciones de uso

Para montar y probar este proyecto en tu entorno local con PostgreSQL, debes ejecutar los scripts en el siguiente orden estricto utilizando tu terminal o tu cliente de base de datos favorito (como DBeaver o pgAdmin):

#### 🔹 Paso 1: Ejecutar `schema.sql`
Este archivo crea la estructura limpia de las tablas y define las relaciones mediante llaves foráneas. Ejecútalo en primer lugar sobre una base de datos vacía para generar las entidades de clientes, productos, ventas y detalles.
```bash
psql -U tu_usuario -d tu_base_datos -f schema.sql
```

#### 🔹 Paso 2: Ejecutar `seed.sql`
Este archivo realiza la carga inicial de datos de prueba (clientes ficticios, productos y el historial de compras). Debe ejecutarse únicamente **después** de haber creado exitosamente el esquema del paso anterior.
```bash
psql -U tu_usuario -d tu_base_datos -f seed.sql
```

#### 🔹 Paso 3: Ejecutar `report.sql`
Este archivo contiene las consultas analíticas del negocio (ordenamientos, promedios, uniones con `JOIN` y agrupaciones con `HAVING`). Ejecútalo al final para extraer las métricas y reportes comerciales con los datos ya poblados.
```bash
psql -U tu_usuario -d tu_base_datos -f report.sql
```
### 4. Diagrama ER en Mermaid

```mermaid
erDiagram
    clientes {
        INT id_cliente PK
        VARCHAR nombre
        VARCHAR email
    }

    productos {
        INT id_producto PK
        VARCHAR nombre
        NUMERIC precio
    }

    ventas {
        INT id_venta PK
        DATE fecha
        INT id_cliente FK
    }

    detalle_venta {
        INT id_detalle PK
        INT id_venta FK
        INT id_producto FK
        INT cantidad
    }

    clientes ||--o{ ventas : "realiza"
    ventas ||--|{ detalle_venta : "contiene"
    productos ||--o{ detalle_venta : "esta_en"
```
