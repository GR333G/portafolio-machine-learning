# 📸 GUÍA RÁPIDA: Capturas de Pantalla para Portafolio

## 🚀 Método Rápido Recomendado

### Para cada proyecto:

1. **Abre el notebook en VS Code o Jupyter**
2. **Ejecuta todas las celdas**: 
   - VS Code: `Ctrl + Shift + P` → "Notebook: Run All"
   - Jupyter: Menu `Cell` → `Run All`
3. **Captura con Windows Snipping Tool**: `Win + Shift + S`
4. **Guarda en la carpeta del proyecto**

---

## 📂 DESAFÍO 3: Análisis de Churn

**Notebook:** `Desafio 3/analisis_churn.ipynb`

### Capturas Recomendadas (4-5):

1. **`01_distribucion_churn.png`**
   - Gráfico de barras con distribución de Churn (Sí/No)
   - Ubicación: Cerca del inicio, análisis exploratorio

2. **`02_distribucion_features.png`**
   - Los 4 gráficos de distribución por género, SeniorCitizen, etc.
   - Muestra relación entre características y churn

3. **`03_correlacion_numericas.png`**
   - Mapa de calor (heatmap) de correlación
   - Muestra relación entre tenure, MonthlyCharges, TotalCharges

4. **`04_metricas_modelos.png`**
   - Tabla de resultados con Accuracy, Precision, Recall, F1-Score
   - Comparación entre Regresión Logística, Random Forest y SVM

5. **`05_classification_report.png`** (opcional)
   - Reporte detallado del mejor modelo

---

## 🍜 DESAFÍO 4: Clasificación de Ramen

**Notebook:** `Desafio 4/desafio_ml.ipynb`

### Capturas Recomendadas (3-4):

1. **`01_exploracion_datos.png`**
   - Info del dataset o estadísticas descriptivas
   - Muestra estructura inicial de los datos

2. **`02_distribucion_calidad.png`**
   - Gráfico de distribución de GoodOrBad (0 y 1)
   - Value counts de la variable objetivo

3. **`03_resultados_modelos.png`**
   - Tabla comparativa con scores de Regresión Logística y SVM
   - Accuracy y AUC-ROC de ambos modelos

4. **`04_classification_report.png`**
   - Reporte de clasificación detallado del mejor modelo
   - Precision, Recall, F1-Score por clase

---

## 📈 DESAFÍO 6: Predicción de Ventas (ARIMA)

**Notebook:** `Desafio 6/Desafio_6_Prediciendo_Ventas.ipynb`

### Capturas Recomendadas (5-6):

1. **`01_serie_temporal_original.png`**
   - Gráfico de línea de las ventas a lo largo del tiempo
   - Muestra la serie completa

2. **`02_descomposicion_serie.png`**
   - Los 4 componentes: Original, Tendencia, Estacionalidad, Residuos
   - Gráfico completo de descomposición

3. **`03_test_estacionariedad.png`**
   - Resultados del test ADF (Augmented Dickey-Fuller)
   - Valores de estadístico y p-valor

4. **`04_acf_pacf.png`**
   - Gráficos de ACF y PACF lado a lado
   - Identificación de parámetros p y q

5. **`05_predicciones_arima.png`**
   - Gráfico comparativo: datos reales vs predicciones
   - Train, Test y forecast del modelo

6. **`06_metricas_evaluacion.png`**
   - Tabla con MAE, MSE, RMSE, MAPE
   - Comparación entre ARIMA manual y auto_arima

---

## 🎬 DESAFÍO 7: Preprocesamiento de Datos

**Notebook:** `Desafio 7/desafio_7_preprocesamiento.ipynb`

### Capturas Recomendadas (5-6):

1. **`01_info_dataset_inicial.png`**
   - Tabla resumen con tipos de datos, nulos, cardinalidad
   - Vista general del dataset crudo

2. **`02_mapa_calor_nulos.png`**
   - Heatmap de valores nulos
   - Visualización de patrones de datos faltantes

3. **`03_porcentaje_nulos.png`**
   - Gráfico de barras horizontales con % de nulos por columna
   - Identificación de columnas problemáticas

4. **`04_distribucion_user_rating.png`**
   - Histograma + boxplot de la variable objetivo
   - Muestra distribución y outliers

5. **`05_tipos_convertidos.png`**
   - Tabla mostrando tipos de datos después de conversión
   - Before/After de la transformación

6. **`06_estadisticas_finales.png`**
   - Describe() del dataset limpio
   - Estadísticas descriptivas finales

---

## ✈️ PRUEBA: Predicción de Precios de Vuelos

**Notebook:** `Prueba/prueba_ml.ipynb`

### Capturas Recomendadas (5-6):

1. **`01_distribucion_precios.png`**
   - Histogramas de precios Business vs Economy
   - 2 histogramas lado a lado

2. **`02_vuelos_por_aerolinea.png`**
   - Gráficos de barras horizontales con frecuencia
   - Separado por clase Business y Economy

3. **`03_precio_por_aerolinea.png`**
   - Boxplots de precio por aerolínea
   - Muestra variabilidad de precios

4. **`04_precio_vs_paradas.png`**
   - Boxplot de precio según número de escalas
   - Relación entre paradas y precio

5. **`05_metricas_modelos.png`**
   - Tabla comparativa con MAE, RMSE, R²
   - Comparación entre Regresión Lineal, Random Forest, Gradient Boosting

6. **`06_feature_importance.png`** (si está disponible)
   - Importancia de variables del Random Forest
   - Qué features más influyen en el precio

---

## 💡 CONSEJOS PROFESIONALES

### Calidad de Capturas:
- ✅ **Resolución clara**: Asegúrate de que el texto sea legible
- ✅ **Tamaño adecuado**: No muy grandes (max 1920px de ancho)
- ✅ **Formato PNG**: Mejor calidad que JPG para gráficos
- ✅ **Sin bordes innecesarios**: Recorta solo lo importante
- ✅ **Consistencia**: Usa el mismo estilo de captura en todo el proyecto

### Nombrado de Archivos:
```
01_nombre_descriptivo.png
02_otro_grafico.png
03_resultados_finales.png
```
- Numera secuencialmente
- Usa nombres descriptivos en minúsculas
- Usa guiones bajos (_) en lugar de espacios

### Organización:
```
Desafio 3/
├── analisis_churn.ipynb
├── README.md
├── screenshots/
│   ├── 01_distribucion_churn.png
│   ├── 02_correlacion.png
│   └── 03_metricas.png
└── datos/
```

---

## 🎯 CHECKLIST POR PROYECTO

### Antes de comprimir cada proyecto:
- [ ] README.md creado
- [ ] Notebook ejecutado completamente
- [ ] 3-6 capturas de pantalla tomadas
- [ ] Capturas guardadas en subcarpeta `/screenshots/`
- [ ] Nombres de archivos descriptivos
- [ ] Datos incluidos (si no son muy pesados)

---

## 📦 CREAR ZIP PARA PORTAFOLIO

### Opción 1: Manual (Windows)
1. Click derecho en la carpeta del proyecto
2. "Enviar a" → "Carpeta comprimida"
3. Renombra: `Desafio_3_Analisis_Churn.zip`

### Opción 2: PowerShell
```powershell
# En la carpeta "Machine Learning"
Compress-Archive -Path "Desafio 3" -DestinationPath "Desafio_3_Analisis_Churn.zip"
Compress-Archive -Path "Desafio 4" -DestinationPath "Desafio_4_Clasificacion_Ramen.zip"
Compress-Archive -Path "Desafio 6" -DestinationPath "Desafio_6_Prediccion_Ventas.zip"
Compress-Archive -Path "Desafio 7" -DestinationPath "Desafio_7_Preprocesamiento.zip"
Compress-Archive -Path "Prueba" -DestinationPath "Prueba_Prediccion_Precios_Vuelos.zip"
```

---

## 🚀 ¡LISTO PARA NOTION!

Cada ZIP contendrá:
- 📓 Notebook completo (.ipynb)
- 📄 README profesional (.md)
- 📊 Dataset(s) de entrada
- 📸 Capturas de visualizaciones clave
- 💾 Modelos guardados (si aplica)

¡Tu portafolio se verá increíble! 🎉
