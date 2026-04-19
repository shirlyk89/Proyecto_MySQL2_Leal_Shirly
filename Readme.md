# Informe Técnico: Sistema de Gestión de Ventas e Inventario - Gaseosas del Valle S.A.

## 1. Descripción del Proyecto
**Empresa:** Gaseosas del Valle S.A.  
**Ubicación:** Girón, Santander.  

Gaseosas del Valle S.A. es una distribuidora autorizada de bebidas gaseosas que actualmente enfrenta un proceso estratégico de expansión hacia los municipios de **Bucaramanga y Piedecuesta**. 

El crecimiento de la operación ha evidenciado las limitaciones del uso de hojas de cálculo, las cuales han generado errores en el registro de inventarios, pérdida de trazabilidad en las ventas y falta de seguridad en la información. Este proyecto implementa una **base de datos relacional en MySQL** diseñada para centralizar la operación y automatizar tareas críticas de control y auditoría.

## 2. modelo entidad-relacion

![alt text](<modelo_entidad-relacion.png>)

## 3. Objetivo General
Diseñar e implementar una arquitectura de datos robusta que administre eficientemente productos, clientes, pedidos y sedes de distribución, incorporando lógica programada (Triggers, Funciones y Vistas) para optimizar la logística y apoyar la toma de decisiones comerciales basadas en datos reales.

---

## 4. Explicación de la Lógica Programada

### A. Funciones de Cálculo y Validación
Se desarrollaron funciones personalizadas para encapsular reglas de negocio complejas:

* **`fn_calcular_total_con_iva(id_p)`**: Calcula el monto total a pagar de un pedido aplicando el impuesto del 19%. Centraliza el cálculo para evitar discrepancias en la facturación.
* **`totalIVA(p_id)`**: Función contable que extrae exclusivamente el valor del impuesto de un pedido para reportes tributarios.
* **`fn_validar_stock(id_p)`**: Actúa como un semáforo lógico. Compara el stock actual frente al mínimo establecido y retorna un mensaje de estado ("Disponible" o "Pocas unidades"), facilitando la gestión de reposición.

### B. Automatización mediante Triggers
El sistema utiliza disparadores automáticos para garantizar la integridad y seguridad de la información:

* **`tr_actualizar_stock`**: Ejecuta un descuento automático en la tabla `productos` cada vez que se inserta un registro en `detalle_pedido`. Esto elimina la necesidad de actualizaciones manuales de inventario.
* **`tr_auditar_cambio_precio`**: Registra en una tabla de auditoría el precio anterior, el nuevo precio y la fecha exacta de modificación cada vez que se actualiza un producto, garantizando transparencia en los cambios de precios.

### C. Vistas Analíticas (Business Intelligence)
Se implementaron vistas para simplificar la obtención de reportes estratégicos:

1.  **`resumen_pedidos_por_sede`**: Consolida el rendimiento de cada punto de venta, mostrando la cantidad de pedidos y el recaudo total.
2.  **`productos_mas_vendidos`**: Clasifica los productos según el volumen de unidades comercializadas, permitiendo identificar las preferencias del mercado.
3.  **`prod_stockAct_menor_stockMin`**: Filtra automáticamente los productos que han alcanzado su nivel crítico de stock para alertar al departamento de compras.
4.  **`clientes_activos`**: Identifica de forma única a los clientes que han generado transacciones, depurando la base de datos de registros inactivos.
5.  **`clientes_min_pedido`**: Cuantifica la fidelidad de los clientes mediante un ranking basado en la cantidad de pedidos registrados por cada uno.

---

## 5. Evidencia de Operación y Escalabilidad
El sistema ha sido diseñado bajo una arquitectura de **Relaciones 1:N (Uno a Muchos)**. Esto permite que:
* Un cliente pueda realizar múltiples pedidos a lo largo del tiempo sin duplicar su información base.
* Las vistas analíticas se actualicen dinámicamente: cada nuevo pedido incrementa automáticamente los contadores de las sedes y los rankings de clientes.
* El historial de auditoría crezca de forma independiente, permitiendo reconstruir la evolución de precios de la empresa.

---

## Ejemplos de consultas y resultados 

[text](../CONSULTAS)





## 7. Recomendaciones para la Expansión Futura
1.  **Módulo Multisede Avanzado:** Implementar tablas de "Transferencias entre Sedes" para gestionar el movimiento de stock desde la bodega principal en Girón hacia las nuevas sucursales en Bucaramanga.
2.  **Seguridad por Roles:** Configurar permisos de usuario (GRANT/REVOKE) para que los operarios solo interactúen con vistas de despacho, mientras la gerencia mantiene el control exclusivo sobre los triggers de auditoría.
3.  **Indexación de Datos:** A medida que la tabla `detalle_pedido` acumule miles de registros, se recomienda crear índices en las llaves foráneas para mantener el alto rendimiento de las consultas y vistas.

---