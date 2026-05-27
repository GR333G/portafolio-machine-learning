# Segmentación de Clientes para Supermercado FreshMart

## Descripción del Proyecto
Este proyecto utiliza técnicas de clustering de Machine Learning para segmentar la base de clientes del supermercado FreshMart. A partir de datos transaccionales históricos, se generan perfiles de clientes basados en sus patrones de compra, permitiendo a la empresa diseñar estrategias de marketing personalizadas y efectivas.

## Objetivo General
El objetivo principal es aplicar técnicas de clustering no supervisado para identificar y caracterizar distintos segmentos de clientes, con el fin de optimizar las estrategias de marketing y mejorar la retención de clientes.

## Objetivos Específicos
1.  **Procesar y limpiar** los datos transaccionales para asegurar su calidad.
2.  **Crear variables de comportamiento** del cliente utilizando la metodología RFM (Recencia, Frecuencia, Monto) y otras métricas relevantes.
3.  **Aplicar y comparar** múltiples algoritmos de clustering (K-Means, Jerárquico, DBSCAN) para encontrar la mejor segmentación.
4.  **Evaluar numéricamente** la calidad de los clusters resultantes.
5.  **Caracterizar y nombrar** cada segmento de cliente, describiendo sus patrones de compra.
6.  **Proponer estrategias de marketing** accionables para cada segmento.

## Pregunta Orientativa (Pregunta de Negocio)
¿Podemos identificar grupos de clientes con comportamientos de compra similares para dirigirnos a ellos con campañas de marketing más efectivas y personalizadas?

## Tarea Empresarial
La tarea es realizar una **segmentación de clientes** para comprender mejor la base de clientes de FreshMart. Esto permitirá a la empresa pasar de un marketing masivo a uno dirigido, mejorando la lealtad del cliente, aumentando el valor de vida del cliente (CLV) y optimizando el retorno de la inversión (ROI) en marketing.

## Preparación y Análisis de Datos

### Datos Usados
El dataset `Retail_Invoices.xlsx` contiene el historial de compras de clientes, con los siguientes campos clave:
- **InvoiceNo**: ID de la boleta.
- **InvoiceDate**: Fecha de la compra.
- **CustomerID**: ID del cliente.
- **Quantity**: Cantidad de productos comprados.
- **price_total**: Monto total de la compra.
- **StockCode**: Cantidad de productos únicos.

### Limpieza de Datos
Se realizó un proceso de limpieza exhaustivo que incluyó:
- Eliminación de registros con `CustomerID` nulos.
- Eliminación de transacciones con cantidades o precios negativos (posibles devoluciones).
- Eliminación de registros duplicados.
- El dataset se redujo de 22,190 a 18,532 registros, resultando en un conjunto de datos limpio y de alta calidad.

#### Código Destacado: Limpieza de Datos
```python
# Crear copia de los datos para limpiar
df_clean = df.copy()

# Eliminar filas con valores faltantes en CustomerID
df_clean = df_clean.dropna(subset=['CustomerID'])

# Eliminar valores negativos en Quantity y price_total
df_clean = df_clean[(df_clean['Quantity'] > 0) & (df_clean['price_total'] > 0)]

# Eliminar duplicados
df_clean = df_clean.drop_duplicates()

print(f"✓ Datos limpios: {df_clean.shape[0]} filas")
```

### Análisis Exploratorio y Transformación de Variables
- Se generaron variables RFM (Recencia, Frecuencia, Monto) y otras métricas como `TotalUnidades`, `TotalProductos` y `TicketPromedio` para cada cliente.
- Se detectaron y manejaron outliers mediante la técnica de **capping al percentil 95**.
- Se aplicó una **transformación logarítmica** (`log1p`) para corregir el sesgo positivo de las variables.
- Finalmente, se realizó una **normalización con StandardScaler** para que todas las variables tuvieran la misma escala, un paso crucial para los algoritmos de clustering.

#### Código Destacado: Generación de Variables RFM
```python
# Fecha de referencia (última fecha del dataset + 1 día)
fecha_referencia = df_clean['InvoiceDate'].max() + pd.Timedelta(days=1)

# Agrupar por cliente y calcular RFM
rfm = df_clean.groupby('CustomerID').agg({
    'InvoiceDate': lambda x: (fecha_referencia - x.max()).days,  # Recencia
    'InvoiceNo': 'nunique',  # Frecuencia
    'price_total': 'sum'  # Monto
}).reset_index()

rfm.columns = ['CustomerID', 'Recencia', 'Frecuencia', 'Monto']
```

## Análisis de Datos y Modelado

Se aplicaron y compararon tres algoritmos de clustering:

1.  **K-Means**: Se determinó un número óptimo de **2 clusters** utilizando el método del codo y el Silhouette Score. Este algoritmo obtuvo el mejor rendimiento en todas las métricas de evaluación.
2.  **Clustering Jerárquico**: Se utilizó para validar los resultados de K-Means, mostrando una estructura de clusters similar.
3.  **DBSCAN**: Se usó para identificar outliers, encontrando que solo un 0.2% de los clientes son ruido, lo que confirma la cohesión de los datos.

### Evaluación de Calidad
La calidad del clustering se evaluó numéricamente, y K-Means fue el algoritmo seleccionado por sus excelentes resultados:
- **Silhouette Score**: 0.3727 (indica clusters razonablemente bien definidos).
- **Davies-Bouldin Index**: 1.0112 (sugiere clusters compactos y bien separados).
- **Calinski-Harabasz Index**: 3630.07 (confirma una buena densidad y separación).

#### Visualización Clave: Clusters K-Means (PCA)
![Visualización de Clusters K-Means con PCA](https://i.imgur.com/rJ5B9pB.png)
*Gráfico generado a partir de la celda 61 del notebook.*

## Resultados: Segmentos de Clientes

Se identificaron dos segmentos de clientes claros y accionables:

#### Visualización Clave: Características de los Segmentos
![Comparación de Características por Cluster](https://i.imgur.com/sZ8aL9g.png)
*Gráfico generado a partir de la celda 79 del notebook.*

### 1. 🏆 Clientes de Alto Valor (45% de los clientes)
- **Quiénes son**: Clientes leales y rentables. Compran con mucha frecuencia (cada 30 días), gastan significativamente más (promedio $3,600) y adquieren una mayor variedad de productos.
- **Estrategia**: **Fidelización y Recompensa**.
  - **Acciones**: Programas de lealtad, acceso anticipado a ofertas, up-selling de productos premium y comunicación personalizada.

### 2. 🛒 Clientes Ocasionales (55% de los clientes)
- **Quiénes son**: Clientes que compran esporádicamente (cada 145 días) y gastan mucho menos (promedio $600).
- **Estrategia**: **Reactivación y Crecimiento**.
  - **Acciones**: Campañas de email marketing con descuentos, promociones en productos de interés y recomendaciones para fomentar el descubrimiento de nuevas categorías.

## Archivo Notebook
Puedes revisar el análisis completo en el siguiente Jupyter Notebook:
[clustering_desafio.ipynb](clustering_desafio.ipynb)
