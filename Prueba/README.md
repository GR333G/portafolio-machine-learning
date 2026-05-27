# ✈️ Predicción de Precios de Boletos de Avión

## 📋 Descripción del Proyecto

Este proyecto desarrolla un sistema completo de predicción de precios de boletos de avión utilizando Machine Learning. Implementa el ciclo completo de Data Science, desde el análisis exploratorio hasta el deployment de modelos de regresión, trabajando con datos reales de vuelos comerciales en clases Business y Economy.

## 🎯 Objetivo del Negocio

**Problema:** Los precios de boletos de avión varían significativamente según múltiples factores (aerolínea, destino, temporada, clase, anticipación), dificultando que clientes encuentren precios competitivos y que agencias oferten correctamente.

**Solución:** Desarrollar un modelo predictivo que estime con precisión el precio de un boleto basándose en características del vuelo, permitiendo a una agencia de viajes en línea:
- Ofrecer estimaciones precisas a clientes
- Optimizar estrategias de pricing
- Mejorar competitividad en el mercado
- Aumentar satisfacción del cliente

## 🛠️ Tecnologías y Herramientas

### Lenguaje de Programación
- **Python 3.x**

### Librerías Principales

#### Manipulación y Análisis de Datos
- `pandas` - Manipulación de DataFrames y análisis
- `numpy` - Operaciones numéricas y arrays

#### Visualización
- `matplotlib` - Gráficos base
- `seaborn` - Visualizaciones estadísticas avanzadas

#### Machine Learning
- `scikit-learn` - Framework principal de ML
  - **Preprocesamiento:**
    - `ColumnTransformer` - Transformación por columnas
    - `Pipeline` - Encadenamiento de transformaciones
    - `OneHotEncoder` - Codificación categórica
    - `StandardScaler` - Estandarización
    - `SimpleImputer` - Imputación de valores nulos
  - **Modelado:**
    - `train_test_split` - División de datos
    - `LinearRegression` - Regresión Lineal
    - `RandomForestRegressor` - Random Forest para regresión
    - `GradientBoostingRegressor` - Gradient Boosting
  - **Evaluación:**
    - `cross_val_score` - Validación cruzada
    - `mean_absolute_error` (MAE)
    - `mean_squared_error` (MSE)
    - `r2_score` (R²)

#### Utilidades
- `IPython.display` - Visualización mejorada en notebooks
- `warnings` - Supresión de advertencias

## 📊 Datasets

### Archivos de Entrada:
1. **business.xlsx** - Vuelos clase Business
2. **economy.xlsx** - Vuelos clase Economy

### Características del Dataset Combinado:

| Variable | Tipo | Descripción |
|----------|------|-------------|
| **airline** | Categórica | Nombre de la aerolínea |
| **from** | Categórica | Ciudad de origen |
| **to** | Categórica | Ciudad de destino |
| **stop** | Categórica | Número de paradas/escalas |
| **clase** | Categórica | Business o Economy (creada) |
| **price** | Numérica | **Precio del boleto (variable objetivo)** |

### Variable Objetivo:
- **price** (float) - Precio del boleto en la moneda correspondiente

## 🔄 Metodología

### 1. Análisis de Calidad de Datos

**Tareas realizadas:**
- Carga de datasets Business y Economy
- Análisis de estructura y dimensiones
- Identificación de valores nulos
- Detección de outliers con método IQR
- Verificación de valores duplicados
- Análisis de tipos de datos

**Problemas identificados:**
- Columna `price` en Business almacenada como object
- Valores inconsistentes en columna `stop`
- Presencia de valores nulos
- Outliers en precios

**Estrategias de tratamiento:**
- Conversión de tipos de datos
- Imputación de nulos (mediana para numéricos, moda para categóricos)
- Análisis contextual de outliers (errores vs casos válidos)
- Limpieza de espacios en blanco en variables categóricas

### 2. Análisis Exploratorio de Datos (EDA)

#### 2.1 Preparación de Datos para EDA
- Combinación de datasets con indicador de clase
- Limpieza de columna `stop` (espacios y caracteres extra)
- Conversión de `price` a numérico en ambos datasets

#### 2.2 Análisis Univariado

**Distribución de Precios:**
- Histogramas separados por clase (Business vs Economy)
- Boxplots para identificar outliers y dispersión
- Estadísticas descriptivas (media, mediana, percentiles)

**Análisis de Variables Categóricas:**
- Frecuencia de vuelos por aerolínea
- Distribución por número de paradas
- Vuelos por ciudad de origen y destino

#### 2.3 Análisis Bivariado

**Precio vs Variables Categóricas:**
- Boxplots de precio por aerolínea (separado por clase)
- Precio por número de paradas
- Precio por ruta (origen-destino)
- Precio por clase de servicio

**Insights visuales:**
- Identificación de aerolíneas premium vs low-cost
- Impacto de escalas en el precio
- Rutas más caras y económicas
- Diferencia Business vs Economy

### 3. Preprocesamiento de Datos

#### 3.1 Separación de Variables
```python
X = df.drop('price', axis=1)  # Features
y = df['price']                # Target
```

#### 3.2 Pipeline de Transformación

**Para variables categóricas:**
- Imputación de nulos con moda
- One-Hot Encoding
- Manejo de categorías no vistas

**Para variables numéricas:**
- Imputación de nulos con mediana
- Estandarización con StandardScaler

**ColumnTransformer:**
- Aplicación selectiva de transformaciones
- Preservación de nombres de columnas

### 4. División de Datos
- **Entrenamiento:** 80%
- **Prueba:** 20%
- **random_state:** 42 (reproducibilidad)

### 5. Entrenamiento de Modelos

#### Modelo 1: Regresión Lineal
**Características:**
- Modelo baseline simple
- Interpretable y rápido
- Relación lineal entre features y precio

**Pipeline:**
```python
LinearRegression() + ColumnTransformer + Preprocessing
```

#### Modelo 2: Random Forest Regressor
**Características:**
- Ensemble de árboles de decisión
- Captura relaciones no lineales
- Robusto a outliers
- Proporciona importancia de features

**Hiperparámetros típicos:**
- n_estimators: 100-200
- max_depth: 10-20
- min_samples_split: 2-5

#### Modelo 3: Gradient Boosting Regressor
**Características:**
- Ensemble secuencial (boosting)
- Alta precisión predictiva
- Bueno con relaciones complejas
- Requiere tuning cuidadoso

**Hiperparámetros típicos:**
- n_estimators: 100-200
- learning_rate: 0.01-0.1
- max_depth: 3-7

### 6. Evaluación de Modelos

#### Métricas Utilizadas:

**1. MAE (Mean Absolute Error)**
- Error promedio absoluto en unidades de precio
- Fácil interpretación
- **Fórmula:** MAE = (1/n) Σ|y_real - y_pred|

**2. MSE (Mean Squared Error)**
- Error cuadrático medio
- Penaliza errores grandes
- **Fórmula:** MSE = (1/n) Σ(y_real - y_pred)²

**3. RMSE (Root Mean Squared Error)**
- Raíz cuadrada del MSE
- Misma unidad que la variable objetivo
- **Fórmula:** RMSE = √MSE

**4. R² (Coeficiente de Determinación)**
- Proporción de varianza explicada
- Rango: [-∞, 1], siendo 1 el ajuste perfecto
- **Interpretación:** 
  - R² = 0.85 → El modelo explica el 85% de la variabilidad

#### Validación Cruzada
- K-Fold Cross-Validation (k=5 típicamente)
- Evaluación robusta del rendimiento
- Prevención de overfitting

### 7. Comparación de Modelos

**Tabla comparativa generada:**

| Modelo | MAE | RMSE | R² | Tiempo |
|--------|-----|------|-----|--------|
| Regresión Lineal | $$$ | $$$ | 0.XX | Rápido |
| Random Forest | $$$ | $$$ | 0.XX | Medio |
| Gradient Boosting | $$$ | $$$ | 0.XX | Lento |

**Criterios de selección:**
- Precisión (R², MAE, RMSE)
- Velocidad de predicción
- Interpretabilidad
- Complejidad de mantenimiento

### 8. Predicción en Nuevos Datos

**Funcionalidad implementada:**
- Carga del mejor modelo entrenado
- Aplicación de preprocessing automático
- Generación de predicciones para vuelos nuevos
- Estimación de intervalos de confianza (opcional)

## 📈 Resultados y Entregables

1. **Modelos entrenados** guardados en formato joblib/pickle
2. **Pipeline completo** de preprocessing + modelo
3. **Métricas de evaluación** para todos los modelos
4. **Visualizaciones:**
   - Distribuciones de precios
   - Análisis bivariados
   - Importancia de features (Random Forest)
   - Residuos del modelo
5. **Reporte de comparación** de modelos
6. **Función de predicción** lista para deployment

## 🚀 Cómo Ejecutar el Proyecto

1. **Instalar dependencias:**
```bash
pip install pandas numpy matplotlib seaborn scikit-learn openpyxl
```

2. **Preparar los datasets:**
   - Colocar `business.xlsx` y `economy.xlsx` en el directorio

3. **Ejecutar el notebook:**
   - Abrir `prueba_ml.ipynb` en Jupyter Notebook
   - Ejecutar todas las celdas secuencialmente

4. **Realizar predicciones:**
   ```python
   # Cargar modelo entrenado
   import joblib
   modelo = joblib.load('modelos_guardados/mejor_modelo.pkl')
   
   # Predecir nuevo vuelo
   nuevo_vuelo = pd.DataFrame({...})
   precio_estimado = modelo.predict(nuevo_vuelo)
   ```

## 📁 Estructura del Proyecto

```
Prueba/
│
├── prueba_ml.ipynb                    # Notebook principal
├── business.xlsx                      # Dataset vuelos Business
├── economy.xlsx                       # Dataset vuelos Economy
├── modelos_guardados/                 # Modelos entrenados
│   ├── mejor_modelo.pkl
│   ├── pipeline_preprocessing.pkl
│   └── random_forest_model.pkl
└── README.md                          # Este archivo
```

## 💡 Insights Clave del Análisis

- **Aerolíneas:** Diferencias significativas en pricing entre aerolíneas
- **Escalas:** Vuelos directos tienden a ser más caros
- **Ruta:** Destinos internacionales premium tienen precios elevados
- **Clase:** Business cuesta típicamente 2-4x más que Economy
- **Temporalidad:** Reservas anticipadas pueden influir en precio (si se incluye la variable)

## 🎓 Aprendizajes Técnicos

- Implementación de pipelines de ML end-to-end
- Manejo de múltiples datasets y su integración
- Construcción de ColumnTransformer para preprocesamiento mixto
- Comparación rigurosa de modelos de regresión
- Interpretación de métricas de regresión
- Preparación de modelos para producción

## 📝 Conclusiones

Este proyecto demuestra la aplicación práctica de Machine Learning en la industria de aviación para resolver un problema de negocio real. Los modelos desarrollados permiten:

**Beneficios para la agencia:**
- Pricing competitivo y dinámico
- Reducción de errores en cotizaciones
- Automatización del proceso de pricing
- Insights sobre factores que influyen en precios

**Beneficios para clientes:**
- Estimaciones precisas y rápidas
- Transparencia en formación de precios
- Mejores decisiones de compra
- Confianza en la agencia

**Próximos pasos potenciales:**
- Incorporar más features (temporada, anticipación, demanda)
- Implementar modelos más avanzados (XGBoost, LightGBM)
- Desarrollar API REST para predicciones en tiempo real
- Crear dashboard interactivo para visualización
- Implementar monitoreo de drift del modelo

---

**Autor:** Gregory Muñoz  
**Fecha:** 2024  
**Tipo de Proyecto:** Machine Learning - Regresión  
**Dominio:** Aviación / Travel Tech  
**Técnicas:** Regresión Lineal, Random Forest, Gradient Boosting, Feature Engineering
