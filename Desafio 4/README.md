# 🍜 Clasificador de Calidad de Ramen

## 📋 Descripción del Proyecto

Este proyecto desarrolla un modelo de clasificación binaria que determina si un paquete de ramen es "bueno" o "malo" basándose en sus características y calificaciones. Se implementa un flujo completo de Machine Learning que incluye análisis de calidad de datos, preprocesamiento, entrenamiento de modelos y evaluación comparativa.

## 🎯 Objetivo

Construir un modelo predictivo que clasifique automáticamente la calidad del ramen utilizando sus atributos, permitiendo:
- Identificar productos de alta calidad
- Ayudar en la toma de decisiones de compra
- Automatizar la evaluación de productos

## 🛠️ Tecnologías y Herramientas

### Lenguaje de Programación
- **Python 3.x**

### Librerías Principales

#### Manipulación y Análisis de Datos
- `pandas` - Análisis y manipulación de datos
- `numpy` - Operaciones numéricas y arrays

#### Machine Learning
- `scikit-learn` - Framework principal de ML
  - `train_test_split` - División de datasets
  - `StandardScaler` - Estandarización de características
  - `LogisticRegression` - Modelo de regresión logística
  - `SVC` - Support Vector Classifier
  - `GridSearchCV` - Optimización de hiperparámetros
  - `classification_report` - Reportes de métricas
  - `roc_auc_score` - Métrica AUC-ROC
  
#### Persistencia de Modelos
- `joblib` - Serialización de modelos entrenados

## 📊 Dataset

**Archivo:** `ramen-ratings.xlsx`

### Características del Dataset:
- **Review #:** Número de reseña (identificador)
- **Brand:** Marca del ramen
- **Variety:** Variedad/sabor del ramen
- **Style:** Estilo de presentación (pack, cup, bowl, etc.)
- **Country:** País de origen
- **Stars:** Calificación en estrellas (variable fuente)
- **Top Ten:** Clasificación top 10 (eliminada por muchos nulos)

### Variable Objetivo Creada:
- **GoodOrBad:** 
  - `1` = Bueno (Stars >= 3.5)
  - `0` = Malo (Stars < 3.5)

## 🔄 Metodología

### 1. Análisis de Calidad de Datos

**Problemas identificados y tratados:**
- **Valores faltantes** en columna `Stars`
- **Columna `Top Ten`** con exceso de valores nulos → Eliminada
- **Valores atípicos (outliers)** en variables numéricas
- **Filas duplicadas** en el dataset

**Estrategias aplicadas:**
- Conversión de `Stars` a valores numéricos con manejo de errores
- Eliminación de filas con valores nulos
- Detección y tratamiento de outliers (percentiles 1% y 99%)
- Eliminación de registros duplicados

### 2. Preprocesamiento de Datos

**Transformaciones realizadas:**

a) **Creación de variable objetivo:**
   - Binarización basada en umbral: Stars >= 3.5

b) **Limpieza:**
   - Eliminación de columnas irrelevantes (`Review #`, `Stars`, `Top Ten`)
   
c) **Codificación de variables categóricas:**
   - One-Hot Encoding con `drop_first=True`
   - Aplicado a: Brand, Variety, Style, Country

d) **Estandarización:**
   - StandardScaler para variables numéricas
   - Normalización a media=0 y desviación estándar=1

### 3. División de Datos
- **Entrenamiento:** 80%
- **Prueba:** 20%
- **random_state:** 42 (reproducibilidad)

### 4. Entrenamiento de Modelos

#### Modelo 1: Regresión Logística
**Hiperparámetros optimizados:**
- `C`: [0.01, 0.1, 1, 10] - Regularización
- **Validación cruzada:** 3-fold CV

**Ventajas:**
- Rápido entrenamiento
- Interpretable
- Probabilidades calibradas

#### Modelo 2: Support Vector Machine (SVM)
**Hiperparámetros optimizados:**
- `C`: [0.01, 0.1, 1, 10] - Parámetro de regularización
- `kernel`: ['linear', 'rbf'] - Tipo de kernel
- **Validación cruzada:** 3-fold CV

**Ventajas:**
- Efectivo en espacios de alta dimensionalidad
- Robusto con márgenes de separación

### 5. Evaluación de Modelos

#### Métricas Utilizadas:

**Accuracy (Exactitud):**
- Proporción total de predicciones correctas

**Classification Report:**
- **Precision:** Proporción de positivos predichos correctamente
- **Recall:** Proporción de positivos reales identificados
- **F1-Score:** Media armónica de Precision y Recall

**AUC-ROC:**
- Área bajo la curva ROC
- Mide la capacidad de discriminación del modelo

### 6. Comparación de Modelos

Se genera una tabla comparativa que incluye:
- Accuracy en conjunto de prueba
- AUC-ROC score
- Identificación del mejor modelo

## 📈 Resultados

El proyecto entrega:
- **Modelos entrenados y optimizados** listos para predicción
- **Comparación cuantitativa** entre Regresión Logística y SVM
- **Identificación del modelo óptimo** basado en métricas de rendimiento
- **Insights** sobre qué características del ramen predicen mejor su calidad

## 🚀 Cómo Ejecutar el Proyecto

1. **Instalar dependencias:**
```bash
pip install pandas numpy scikit-learn joblib openpyxl
```

2. **Preparar el dataset:**
   - Colocar `ramen-ratings.xlsx` en el directorio del proyecto

3. **Ejecutar el notebook:**
   - Abrir `desafio_ml.ipynb` en Jupyter Notebook
   - Ejecutar todas las celdas secuencialmente

## 📁 Estructura del Proyecto

```
Desafio 4/
│
├── desafio_ml.ipynb              # Notebook principal del proyecto
├── ramen-ratings.xlsx            # Dataset de entrada
└── README.md                      # Este archivo
```

## 💡 Insights Clave

- La calidad del ramen puede predecirse efectivamente usando características categóricas
- La marca y variedad son predictores significativos
- La Regresión Logística generalmente obtiene mejor balance entre simplicidad y rendimiento
- El preprocesamiento adecuado (manejo de outliers y nulos) es crucial para el éxito del modelo

## 🎓 Aprendizajes

- Importancia del análisis de calidad de datos antes del modelado
- Técnicas de codificación para variables categóricas de alta cardinalidad
- Comparación práctica entre algoritmos de clasificación
- Uso de validación cruzada para optimización robusta de hiperparámetros

## 📝 Conclusiones

Este proyecto demuestra un flujo completo de clasificación binaria, desde la limpieza de datos hasta la evaluación de modelos. Los resultados permiten automatizar la evaluación de calidad de productos basándose en sus características, con aplicaciones prácticas en recomendación y análisis de productos.

---

**Autor:** Gregory Muñoz  
**Fecha:** 2024  
**Tipo de Proyecto:** Machine Learning - Clasificación Binaria
