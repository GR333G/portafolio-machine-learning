# 🤖 Portafolio de Machine Learning

Colección de proyectos de Machine Learning que abarcan todo el ciclo de vida de Data Science: análisis exploratorio, preprocesamiento, modelado, evaluación e interpretación de resultados.

## 🗂️ Proyectos

| # | Proyecto | Tipo | Técnicas Clave |
|---|----------|------|----------------|
| 1 | [Introducción a ML](#1--introducción-a-ml) | Clasificación / Regresión | Modelos base, EDA |
| 2 | [Segmentación de Clientes - FreshMart](#2--segmentación-de-clientes---freshmart) | Clustering | K-Means, DBSCAN, Jerárquico, RFM |
| 3 | [Análisis de Churn - Telecomunicaciones](#3--análisis-de-churn---telecomunicaciones) | Clasificación | Logistic Regression, Random Forest, SVM |
| 4 | [Clasificador de Calidad de Ramen](#4--clasificador-de-calidad-de-ramen) | Clasificación Binaria | SVC, GridSearchCV, Pipelines |
| 5 | [Predicción de Ventas con ARIMA](#5--predicción-de-ventas-con-arima) | Series de Tiempo | ARIMA, Auto-ARIMA, Descomposición Estacional |
| 6 | [Preprocesamiento Avanzado - Dataset Anime](#6--preprocesamiento-avanzado---dataset-anime) | Preprocesamiento | Encoding, Scaling, Imputation, Outliers |
| 7 | [Predicción de Precios de Boletos de Avión](#7--predicción-de-precios-de-boletos-de-avión) | Regresión | Random Forest, Gradient Boosting, Pipelines |

---

## 📁 Estructura del Repositorio

```
├── Desafio 1/          # Introducción a ML
├── Desafio 2/          # Segmentación de Clientes
├── Desafio 3/          # Churn Analysis
├── Desafio 4/          # Clasificador Ramen
├── Desafio 6/          # Predicción de Ventas ARIMA
├── Desafio 7/          # Preprocesamiento Avanzado
└── Prueba/             # Predicción Precios Vuelos
```

---

## 📌 Detalle de Proyectos

### 1. 📚 Introducción a ML
**Notebook:** `Desafio 1/ML_Desafio_Introduccion.ipynb`

Primer acercamiento a los conceptos fundamentales de Machine Learning con Python y scikit-learn.

**Tecnologías:** Python · pandas · scikit-learn · matplotlib

---

### 2. 🛒 Segmentación de Clientes - FreshMart
**Notebook:** `Desafio 2/clustering_desafio.ipynb`

Segmentación de clientes de un supermercado aplicando metodología **RFM** (Recencia, Frecuencia, Monto) y algoritmos de clustering para diseñar estrategias de marketing personalizadas.

**Highlights:**
- Generación de variables RFM y métricas adicionales de comportamiento
- Comparativa de K-Means, Clustering Jerárquico y DBSCAN
- Tratamiento de outliers con capping al percentil 95
- Propuesta de estrategias de marketing por segmento

**Tecnologías:** Python · pandas · scikit-learn · seaborn · matplotlib

---

### 3. 📉 Análisis de Churn - Telecomunicaciones
**Notebook:** `Desafio 3/analisis_churn.ipynb`

Modelo predictivo para identificar clientes con alto riesgo de abandonar el servicio de telecomunicaciones, habilitando campañas de retención proactivas.

**Highlights:**
- EDA completo con análisis de correlaciones y distribuciones
- Comparativa de Regresión Logística, Random Forest y SVM
- Optimización de hiperparámetros con GridSearchCV
- Análisis de importancia de variables

**Tecnologías:** Python · pandas · scikit-learn · seaborn · matplotlib

---

### 4. 🍜 Clasificador de Calidad de Ramen
**Notebook:** `Desafio 4/desafio_ml.ipynb`

Clasificación binaria para determinar si un producto de ramen es "bueno" o "malo" basándose en sus atributos y calificaciones. Proyecto end-to-end con Pipelines de scikit-learn.

**Highlights:**
- Creación de variable objetivo desde calificaciones (Stars ≥ 3.5)
- Pipelines completos de preprocesamiento y modelado
- Optimización con GridSearchCV
- Persistencia del modelo con joblib

**Tecnologías:** Python · pandas · scikit-learn · joblib

---

### 5. 📈 Predicción de Ventas con ARIMA
**Notebook:** `Desafio 6/Desafio_6_Prediciendo_Ventas.ipynb`

Análisis de series de tiempo para predecir ventas mensuales futuras con ARIMA. Incluye descomposición estacional, tests de estacionariedad y búsqueda automática de parámetros.

**Highlights:**
- Test de Dickey-Fuller para verificar estacionariedad
- Descomposición de tendencia, estacionalidad y residuos
- Auto-ARIMA para selección automática de parámetros (p, d, q)
- Evaluación con MAE, MSE, RMSE y MAPE

**Tecnologías:** Python · pandas · statsmodels · pmdarima · matplotlib

---

### 6. 🎬 Preprocesamiento Avanzado - Dataset Anime
**Notebook:** `Desafio 7/desafio_7_preprocesamiento.ipynb`

Pipeline de preprocesamiento exhaustivo sobre un dataset de anime de IMDB. Proyecto de referencia para técnicas profesionales de limpieza y transformación de datos.

**Highlights:**
- Manejo de valores nulos con múltiples estrategias de imputación
- Detección y tratamiento de outliers
- LabelEncoder, OneHotEncoder para variables categóricas
- StandardScaler y MinMaxScaler para normalización

**Tecnologías:** Python · pandas · numpy · scikit-learn · seaborn

---

### 7. ✈️ Predicción de Precios de Boletos de Avión
**Notebook:** `Prueba/prueba_ml.ipynb`

Sistema completo de predicción de precios de vuelos con datos reales de Business y Economy. Implementa el ciclo completo de ML con validación cruzada y comparativa de modelos.

**Highlights:**
- ColumnTransformer para preprocesamiento diferenciado por tipo de variable
- Pipelines end-to-end desde raw data hasta predicción
- Comparativa de Regresión Lineal, Random Forest y Gradient Boosting
- Validación cruzada y análisis de R², MAE, RMSE

**Tecnologías:** Python · pandas · scikit-learn · seaborn · matplotlib

---

## 🛠️ Stack Tecnológico

![Python](https://img.shields.io/badge/Python-3.x-blue?logo=python)
![scikit-learn](https://img.shields.io/badge/scikit--learn-orange?logo=scikit-learn)
![pandas](https://img.shields.io/badge/pandas-150458?logo=pandas)
![NumPy](https://img.shields.io/badge/NumPy-013243?logo=numpy)
![statsmodels](https://img.shields.io/badge/statsmodels-blue)
![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-orange?logo=jupyter)

---

## 🚀 Cómo Ejecutar los Notebooks

1. Clonar el repositorio:
   ```bash
   git clone https://github.com/TU_USUARIO/portafolio-machine-learning.git
   ```

2. Instalar dependencias:
   ```bash
   pip install pandas numpy scikit-learn matplotlib seaborn statsmodels pmdarima joblib openpyxl
   ```

3. Abrir Jupyter Notebook o VS Code y ejecutar el notebook del proyecto deseado.

---

## 👤 Autor

**Gregory Muñoz**  
[LinkedIn](#) · [GitHub](#)
