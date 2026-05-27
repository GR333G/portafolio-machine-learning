# 🎬 Preprocesamiento Avanzado de Datos - IMDB Anime Dataset

## 📋 Descripción del Proyecto

Este proyecto se enfoca en el preprocesamiento exhaustivo y profesional de datos para un dataset de anime de IMDB. Implementa técnicas avanzadas de limpieza, transformación y preparación de datos, abordando problemas reales como valores nulos, tipos de datos inconsistentes, outliers y variables no estructuradas. Es un proyecto fundamental que sienta las bases para cualquier análisis o modelado posterior.

## 🎯 Objetivo

Realizar un preprocesamiento completo y sistemático del dataset de anime, incluyendo:
- Análisis exhaustivo de calidad de datos
- Identificación y tratamiento de valores nulos
- Conversión y normalización de tipos de datos
- Detección y manejo de outliers
- Transformación de variables no estructuradas
- Codificación de variables categóricas
- Estandarización y normalización de variables numéricas
- Generación de dataset limpio y listo para modelado

## 🛠️ Tecnologías y Herramientas

### Lenguaje de Programación
- **Python 3.x**

### Librerías Principales

#### Manipulación y Análisis de Datos
- `pandas` - Manipulación de DataFrames
- `numpy` - Operaciones numéricas y arrays

#### Visualización
- `matplotlib` - Gráficos base
- `seaborn` - Visualizaciones estadísticas avanzadas

#### Preprocesamiento y Transformación
- `sklearn.preprocessing`
  - `LabelEncoder` - Codificación ordinal de etiquetas
  - `OneHotEncoder` - Codificación one-hot
  - `StandardScaler` - Estandarización (media=0, std=1)
  - `MinMaxScaler` - Normalización a rango [0,1]
- `sklearn.impute`
  - `SimpleImputer` - Imputación de valores nulos

#### Utilidades del Sistema
- `sys`, `platform`, `os`, `pathlib` - Gestión de rutas y sistema

## 📊 Dataset

**Archivo:** `imdb_anime.xlsx`

### Características Originales:

| Columna | Tipo Original | Descripción | Problemas Identificados |
|---------|---------------|-------------|-------------------------|
| **Title** | object | Nombre del anime | Identificador/texto |
| **Genre** | object | Géneros (multi-valor) | Categórica multi-valor |
| **User Rating** | object | Calificación usuarios | Almacenada como texto |
| **Number of Votes** | object | Cantidad de votos | Comas como separadores |
| **Runtime** | object | Duración | Formato "XX min" o "Xh XXmin" |
| **Year** | object | Año de lanzamiento | Formato "(YYYY– )" |
| **Summary** | object | Resumen argumento | Texto libre, 48.5% nulos |
| **Stars** | object | Actores principales | Texto libre, 70% nulos |
| **Certificate** | object | Clasificación edad | Categórica ordinal |
| **Episode** | int/object | Número episodio | Binaria implícita |
| **Episode Title** | object | Título episodio | Texto libre, 23.6% nulos |
| **Metascore** | float | Puntuación crítica | 99.2% nulos |
| **Gross** | object | Recaudación | 45.2% nulos |

### Variable Objetivo:
- **User Rating** (float) - Calificación de usuarios [0-10]

## 🔄 Metodología

### 1. Análisis Exploratorio Inicial

**Tareas realizadas:**
- Carga y exploración de dimensiones
- Identificación de tipos de datos
- Análisis de valores nulos y porcentajes
- Cálculo de cardinalidad (valores únicos)
- Generación de tabla resumen con tipos semánticos

**Visualizaciones:**
- Mapa de calor de valores nulos
- Gráfico de barras de porcentaje de nulos por columna
- Identificación visual de columnas problemáticas

### 2. Identificación de Problemas de Calidad

**Problemas detectados:**
1. **Valores nulos excesivos:** Metascore (99.2%), Stars (70%), Summary (48.5%)
2. **Tipos incorrectos:** Variables numéricas almacenadas como object
3. **Formatos inconsistentes:** Runtime, Year con caracteres no numéricos
4. **Separadores inapropiados:** Number of Votes con comas
5. **Duplicados:** Filas y títulos duplicados

### 3. Limpieza y Transformación de Datos

#### 3.1 Eliminación de Columnas Irrelevantes

**Criterios de eliminación:**
- Exceso de valores nulos (>40%)
- Información no relevante para modelado
- Texto libre sin procesamiento NLP

**Columnas eliminadas:**
- `Summary` - Texto libre, 48.5% nulos
- `Stars` - Texto libre, 70% nulos
- `Metascore` - 99.2% nulos, prácticamente vacía
- `Episode Title` - Identificador, no predictiva
- `Gross` - 45.2% nulos, solo relevante para películas

#### 3.2 Conversión de Tipos de Datos

**Transformaciones aplicadas:**

**User Rating (object → float):**
```python
pd.to_numeric(df['User Rating'], errors='coerce')
```

**Number of Votes (object → int):**
```python
# Eliminar comas y convertir
df['Number of Votes'].str.replace(',', '').astype(int)
```

**Runtime (object → int en minutos):**
```python
# Parser personalizado para formatos:
# "24 min" → 24
# "1h 30min" → 90
# "90 min" → 90
```

**Year (object → int):**
```python
# Extracción de 4 dígitos del año
# "(1999– )" → 1999
# "-2023" → 2023
```

**Episode (object → Int64):**
```python
pd.to_numeric(df['Episode'], errors='coerce').astype('Int64')
```

#### 3.3 Manejo de Valores Nulos

**Estrategias aplicadas:**

**Variables numéricas:**
- Imputación con **mediana** (robusta a outliers)
- Aplicado a: User Rating, Number of Votes, Runtime

**Variables categóricas:**
- Imputación con **moda** (valor más frecuente)
- Aplicado a: Certificate, Genre

**Eliminación:**
- Filas con múltiples valores nulos críticos

#### 3.4 Detección y Tratamiento de Outliers

**Método:** Rango Intercuartílico (IQR)
- **Q1:** Percentil 25
- **Q3:** Percentil 75
- **IQR:** Q3 - Q1
- **Límite inferior:** Q1 - 1.5 × IQR
- **Límite superior:** Q3 + 1.5 × IQR

**Tratamiento:**
- Identificación visual con boxplots
- Análisis de impacto
- Opciones: eliminación, reemplazo o retención según contexto

#### 3.5 Codificación de Variables Categóricas

**Label Encoding (ordinal):**
- Aplicado a variables con orden natural
- Ejemplo: Certificate (G < PG < PG-13 < R)

**One-Hot Encoding:**
- Aplicado a variables categóricas nominales
- Ejemplo: Genre, Title
- Parámetro `drop_first=True` para evitar multicolinealidad

#### 3.6 Normalización y Estandarización

**StandardScaler (Estandarización):**
- Media = 0, Desviación estándar = 1
- **Fórmula:** z = (x - μ) / σ
- **Uso:** Para algoritmos sensibles a escala (SVM, KNN, Redes Neuronales)

**MinMaxScaler (Normalización):**
- Rango [0, 1]
- **Fórmula:** x' = (x - min) / (max - min)
- **Uso:** Para algoritmos que requieren rangos acotados

### 4. Análisis Exploratorio Post-Limpieza

**Visualizaciones generadas:**
- Distribución de User Rating (histograma + KDE + boxplot)
- Correlación entre variables numéricas (heatmap)
- Distribución por géneros
- Análisis temporal (animes por año)
- Relación Runtime vs Rating

### 5. Exportación de Datos Procesados

**Salidas generadas:**
- Dataset limpio en formato CSV
- Gráficos de calidad de datos en PNG
- Directorio de outputs organizado

## 📈 Entregables del Proyecto

1. **Dataset limpio** (`df_final.csv` en carpeta `data/`)
2. **Visualizaciones** guardadas en carpeta `outputs/`:
   - Mapa de nulos
   - Porcentajes de valores faltantes
   - Distribución de variable objetivo
   - Análisis de outliers
3. **Notebook documentado** con todo el proceso
4. **Escaladores entrenados** (opcional, en carpeta `models/`)

## 🚀 Cómo Ejecutar el Proyecto

1. **Instalar dependencias:**
```bash
pip install pandas numpy matplotlib seaborn scikit-learn openpyxl
```

2. **Estructura de directorios:**
```
Desafio 7/
├── data/                     # Datos originales y procesados
│   └── df_final.csv
├── models/                   # Escaladores/encoders guardados
├── outputs/                  # Gráficos generados
└── desafio_7_preprocesamiento.ipynb
```

3. **Preparar el dataset:**
   - Colocar `imdb_anime.xlsx` en el directorio raíz o ajustar ruta en el código

4. **Ejecutar el notebook:**
   - Abrir `desafio_7_preprocesamiento.ipynb`
   - Ejecutar todas las celdas en orden

## 📁 Estructura del Proyecto

```
Desafio 7/
│
├── desafio_7_preprocesamiento.ipynb  # Notebook principal
├── imdb_anime.xlsx                    # Dataset original
├── data/
│   └── df_final.csv                   # Dataset procesado
├── models/                            # Transformadores guardados
└── outputs/                           # Visualizaciones
    ├── mapa_nulos.png
    ├── nulos_por_columna.png
    └── dist_user_rating.png
```

## 💡 Insights Clave

- **Calidad de datos:** El 40% de las variables originales tenían problemas significativos
- **Tipos incorrectos:** Variables numéricas almacenadas como texto son comunes en datos reales
- **Valores nulos:** Requieren análisis contextual antes de decidir estrategia
- **Outliers:** No siempre son errores; pueden ser casos legítimos
- **Transformación:** Parsing personalizado necesario para formatos complejos
- **Normalización:** Mejora significativamente el rendimiento de muchos algoritmos

## 🎓 Aprendizajes

- Análisis sistemático de calidad de datos
- Técnicas avanzadas de parsing y transformación
- Manejo profesional de valores nulos y outliers
- Codificación efectiva de variables categóricas
- Estandarización y normalización de datos
- Documentación y organización de proyectos de datos
- Visualización de calidad de datos

## 📝 Conclusiones

Este proyecto demuestra la importancia crítica del preprocesamiento en el pipeline de Machine Learning. El 80% del tiempo en un proyecto real se dedica a la limpieza y preparación de datos. Un preprocesamiento riguroso como el implementado aquí:

- Mejora la calidad de los modelos predictivos
- Reduce errores y problemas en fases posteriores
- Facilita la interpretación de resultados
- Garantiza reproducibilidad del análisis
- Establece bases sólidas para el modelado

El dataset resultante está completamente preparado para ser utilizado en tareas de:
- Regresión (predecir User Rating)
- Clasificación (categorizar anime por rating)
- Clustering (agrupar animes similares)
- Análisis exploratorio avanzado

---

**Autor:** Gregory Muñoz  
**Fecha:** 2024  
**Tipo de Proyecto:** Data Preprocessing & Data Engineering  
**Técnicas:** Limpieza de datos, Transformación, Normalización, Feature Engineering
