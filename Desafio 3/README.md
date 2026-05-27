# 📊 Análisis de Fuga de Clientes (Churn) - Telecomunicaciones

## 📋 Descripción del Proyecto

Este proyecto tiene como objetivo predecir la fuga de clientes (churn) en una empresa de telecomunicaciones mediante técnicas de Machine Learning. Se realiza un análisis exhaustivo de los datos, preprocesamiento y entrenamiento de múltiples modelos de clasificación para identificar qué clientes tienen mayor probabilidad de abandonar el servicio.

## 🎯 Objetivo

Desarrollar un modelo predictivo que identifique con precisión los clientes con alto riesgo de churn, permitiendo a la empresa:
- Implementar estrategias de retención personalizadas
- Reducir la tasa de abandono de clientes
- Optimizar los recursos de marketing y atención al cliente

## 🛠️ Tecnologías y Herramientas

### Lenguaje de Programación
- **Python 3.x**

### Librerías Principales

#### Manipulación y Análisis de Datos
- `pandas` - Manipulación y análisis de datos
- `numpy` - Operaciones numéricas

#### Visualización
- `matplotlib` - Creación de gráficos
- `seaborn` - Visualizaciones estadísticas avanzadas

#### Machine Learning
- `scikit-learn` - Biblioteca principal de ML
  - `train_test_split` - División de datos
  - `StandardScaler` - Normalización de datos
  - `LogisticRegression` - Regresión Logística
  - `RandomForestClassifier` - Random Forest
  - `SVC` - Support Vector Machine
  - `GridSearchCV` - Búsqueda de hiperparámetros
  - `classification_report` - Métricas de evaluación
  - `accuracy_score` - Métrica de precisión

## 📊 Dataset

**Archivo:** `Telco-Customer-Churn.xlsx`

### Características principales:
- **Variables demográficas:** género, edad (SeniorCitizen), pareja, dependientes
- **Información del servicio:** tipo de contrato, servicios adicionales, facturación
- **Variables numéricas:** tenure (antigüedad), MonthlyCharges (cargo mensual), TotalCharges (cargo total)
- **Variable objetivo:** Churn (Sí/No)

## 🔄 Metodología

### 1. Análisis Exploratorio de Datos (EDA)
- Exploración inicial del dataset
- Análisis de distribución de variables
- Identificación de patrones y correlaciones
- Visualización de la relación entre características y churn

### 2. Preprocesamiento de Datos
- **Limpieza de datos:**
  - Manejo de valores nulos en `TotalCharges`
  - Imputación con la mediana
- **Transformación de variables:**
  - Eliminación de la columna `customerID`
  - Codificación de variables binarias (género, Partner, Dependents, etc.)
  - One-Hot Encoding para variables categóricas multiclase
- **Normalización:**
  - StandardScaler para variables numéricas (tenure, MonthlyCharges, TotalCharges)

### 3. División de Datos
- **Entrenamiento:** 80%
- **Prueba:** 20%
- Estratificación para mantener la proporción de clases

### 4. Modelado y Optimización

#### Modelos Implementados:

**a) Regresión Logística**
- Hiperparámetros optimizados: C, solver
- Búsqueda en grilla: `GridSearchCV` con 5-fold CV

**b) Random Forest**
- Hiperparámetros optimizados: n_estimators, max_depth, min_samples_split
- Búsqueda en grilla con validación cruzada

**c) Support Vector Machine (SVM)**
- Hiperparámetros optimizados: C, gamma, kernel
- Kernels evaluados: RBF, Linear

### 5. Evaluación de Modelos

#### Métricas utilizadas:
- **Accuracy:** Proporción de predicciones correctas
- **Precision:** Precisión en predicciones positivas
- **Recall:** Sensibilidad (tasa de detección de churns)
- **F1-Score:** Media armónica de Precision y Recall

## 📈 Resultados Esperados

El proyecto entrega:
- Modelos entrenados y optimizados
- Comparación de rendimiento entre algoritmos
- Identificación del mejor modelo para predicción de churn
- Insights sobre los factores más relevantes para la fuga de clientes

## 🚀 Cómo Ejecutar el Proyecto

1. **Instalar dependencias:**
```bash
pip install pandas numpy matplotlib seaborn scikit-learn openpyxl
```

2. **Preparar el dataset:**
   - Colocar el archivo `Telco-Customer-Churn.xlsx` en el mismo directorio

3. **Ejecutar el notebook:**
   - Abrir `analisis_churn.ipynb` en Jupyter Notebook o JupyterLab
   - Ejecutar las celdas secuencialmente

## 📁 Estructura del Proyecto

```
Desafio 3/
│
├── analisis_churn.ipynb          # Notebook principal con todo el análisis
├── Telco-Customer-Churn.xlsx     # Dataset de entrada
└── README.md                      # Este archivo
```

## 💡 Insights Clave

- Los clientes con menor antigüedad (tenure) tienen mayor probabilidad de churn
- Los cargos mensuales altos están correlacionados con mayor fuga
- El tipo de contrato y los servicios contratados son factores predictivos importantes
- La optimización de hiperparámetros mejora significativamente el rendimiento

## 📝 Conclusiones

Este proyecto demuestra la aplicación práctica de técnicas de Machine Learning para resolver un problema de negocio real. Los modelos desarrollados permiten identificar proactivamente clientes en riesgo, facilitando la toma de decisiones estratégicas para mejorar la retención.

---

**Autor:** Gregory Muñoz  
**Fecha:** 2024  
**Tipo de Proyecto:** Machine Learning - Clasificación Binaria
