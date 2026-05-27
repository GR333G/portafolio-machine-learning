# 📈 Predicción de Ventas con Series de Tiempo - ARIMA

## 📋 Descripción del Proyecto

Este proyecto implementa técnicas avanzadas de análisis de series de tiempo para predecir las ventas mensuales futuras de una tienda. Se utiliza el modelo ARIMA (AutoRegressive Integrated Moving Average) con descomposición estacional, identificación sistemática de parámetros y evaluación exhaustiva del rendimiento predictivo.

## 🎯 Objetivo

Desarrollar un modelo robusto de predicción de ventas que permita:
- Proyectar ventas mensuales futuras con precisión
- Identificar tendencias y patrones estacionales
- Apoyar la toma de decisiones en planificación de inventario y recursos
- Optimizar estrategias comerciales basadas en pronósticos confiables

## 🛠️ Tecnologías y Herramientas

### Lenguaje de Programación
- **Python 3.x**

### Librerías Principales

#### Manipulación y Análisis de Datos
- `pandas` - Manipulación de datos y series temporales
- `numpy` - Operaciones numéricas

#### Visualización
- `matplotlib` - Gráficos base
  - `matplotlib.dates` - Formato de fechas en gráficos
- `seaborn` - Visualizaciones estadísticas elegantes

#### Series de Tiempo y ARIMA
- `statsmodels` - Modelos estadísticos
  - `seasonal_decompose` - Descomposición de series temporales
  - `adfuller` - Test de estacionariedad (Augmented Dickey-Fuller)
  - `ARIMA` - Modelo ARIMA
  - `plot_acf` - Gráfico de autocorrelación
  - `plot_pacf` - Gráfico de autocorrelación parcial
- `pmdarima` - Auto ARIMA
  - `auto_arima` - Búsqueda automática de parámetros óptimos

#### Métricas de Evaluación
- `sklearn.metrics`
  - `mean_absolute_error` (MAE)
  - `mean_squared_error` (MSE)
  - RMSE (calculado manualmente)
  - MAPE (Mean Absolute Percentage Error)

## 📊 Dataset

**Archivo:** `Sales_Data.xlsx`

### Características:
- **Frecuencia:** Mensual (Monthly Start - MS)
- **Variable temporal:** Fecha/mes
- **Variable objetivo:** Ventas mensuales
- **Preprocesamiento:** Interpolación para valores faltantes puntuales

## 🔄 Metodología

### 1. Importación y Exploración de Datos

**Pasos iniciales:**
- Carga del dataset desde Excel
- Conversión de columna de fecha a formato datetime
- Establecimiento del índice temporal
- Configuración de frecuencia mensual
- Visualización inicial de la serie

### 2. Descomposición de la Serie Temporal

**Método:** Descomposición aditiva con periodo = 12 meses

**Componentes extraídos:**
1. **Tendencia (Trend):** Dirección general a largo plazo
2. **Estacionalidad (Seasonal):** Patrones cíclicos regulares
3. **Residuos (Residual):** Ruido aleatorio no explicado

**Visualización:** Gráficos separados de cada componente para análisis visual

### 3. Identificación de Parámetros ARIMA (p, d, q)

#### 3.1 Test de Estacionariedad - Parámetro **d**

**Test Augmented Dickey-Fuller (ADF):**
- **H₀:** La serie tiene raíz unitaria (no es estacionaria)
- **H₁:** La serie es estacionaria
- **Criterio:** p-valor ≤ 0.05 → serie estacionaria

**Proceso iterativo:**
- Si no es estacionaria → aplicar diferenciación
- Incrementar d y repetir test
- Continuar hasta lograr estacionariedad

#### 3.2 Gráficos ACF y PACF - Parámetros **p** y **q**

**ACF (Autocorrelación):**
- Identifica el orden del componente MA
- Primer lag significativo fuera de banda → **q**

**PACF (Autocorrelación Parcial):**
- Identifica el orden del componente AR
- Primer lag significativo fuera de banda → **p**

### 4. Modelado ARIMA

#### Enfoque 1: ARIMA Manual (statsmodels)
- Selección manual de parámetros (p, d, q) basada en análisis ACF/PACF
- Entrenamiento con 80% de los datos
- Validación con 20% restante

#### Enfoque 2: Auto ARIMA (pmdarima)
- Búsqueda automática de parámetros óptimos
- Rango de búsqueda: p=[0,5], q=[0,5]
- Criterio de selección: AIC (Akaike Information Criterion)
- Método stepwise para eficiencia computacional

### 5. División de Datos
- **Entrenamiento (Train):** 80% de las observaciones
- **Prueba (Test):** 20% de las observaciones
- División temporal (no aleatoria, respeta orden cronológico)

### 6. Predicción y Evaluación

**Generación de predicciones:**
- Forecast para el periodo de prueba
- Horizonte de predicción = longitud del conjunto test

**Métricas de evaluación:**

1. **MAE (Mean Absolute Error):**
   - Error promedio absoluto
   - Misma unidad que la variable objetivo

2. **MSE (Mean Squared Error):**
   - Error cuadrático medio
   - Penaliza errores grandes

3. **RMSE (Root Mean Squared Error):**
   - Raíz cuadrada del MSE
   - Interpretable en unidades originales

4. **MAPE (Mean Absolute Percentage Error):**
   - Error porcentual promedio
   - Útil para comparar series de diferentes escalas

### 7. Visualización de Resultados

**Gráfico comparativo:**
- Serie de entrenamiento (histórico)
- Serie de prueba (valores reales)
- Predicciones ARIMA manual
- Predicciones auto_arima
- Análisis visual del ajuste

## 📈 Resultados Entregables

El proyecto proporciona:
- **Modelos ARIMA entrenados** (manual y automático)
- **Parámetros óptimos identificados** (p, d, q)
- **Predicciones para el periodo de prueba**
- **Métricas de evaluación completas** (MAE, MSE, RMSE, MAPE)
- **Visualizaciones detalladas** de la serie y componentes
- **Comparación entre métodos** de selección de parámetros

## 🚀 Cómo Ejecutar el Proyecto

1. **Instalar dependencias:**
```bash
pip install pandas numpy matplotlib seaborn statsmodels pmdarima scikit-learn openpyxl
```

2. **Preparar el dataset:**
   - Colocar `Sales_Data.xlsx` en el directorio del proyecto

3. **Ejecutar el notebook:**
   - Abrir `Desafio_6_Prediciendo_Ventas.ipynb` en Jupyter Notebook
   - Ejecutar las celdas en orden secuencial

## 📁 Estructura del Proyecto

```
Desafio 6/
│
├── Desafio_6_Prediciendo_Ventas.ipynb    # Notebook principal
├── Sales_Data.xlsx                        # Dataset de ventas mensuales
└── README.md                               # Este archivo
```

## 💡 Insights Clave

- **Estacionariedad:** Requisito fundamental para ARIMA - verificada con test ADF
- **Descomposición:** Permite entender la estructura subyacente de la serie
- **Auto ARIMA:** Automatiza la búsqueda exhaustiva de parámetros óptimos
- **Validación temporal:** División respeta el orden cronológico de los datos
- **Múltiples métricas:** Evaluación integral del rendimiento predictivo

## 🎓 Aprendizajes

- Implementación práctica de modelos ARIMA para series temporales
- Técnicas de descomposición estacional
- Identificación sistemática de parámetros mediante ACF/PACF
- Test de estacionariedad (ADF)
- Comparación entre selección manual y automática de parámetros
- Interpretación de métricas de series temporales

## 📝 Conclusiones

Este proyecto demuestra la aplicación completa de metodologías de series de tiempo para pronóstico de ventas. El modelo ARIMA desarrollado permite generar predicciones confiables que pueden utilizarse para:
- Planificación de inventarios
- Asignación de recursos
- Presupuestación financiera
- Estrategias de marketing estacional

La combinación de análisis exploratorio, descomposición, identificación rigurosa de parámetros y evaluación exhaustiva garantiza resultados robustos y aplicables al negocio.

---

**Autor:** Gregory Muñoz  
**Fecha:** 2024  
**Tipo de Proyecto:** Machine Learning - Series de Tiempo (Time Series Forecasting)  
**Técnica Principal:** ARIMA (AutoRegressive Integrated Moving Average)
