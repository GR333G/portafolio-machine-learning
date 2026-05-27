"""
Script para generar capturas de pantalla de notebooks para portafolio
Ejecutar: python generar_capturas.py
"""

import os
import subprocess
from pathlib import Path
import time

# Configuración de proyectos
PROYECTOS = {
    "Desafio 3": {
        "notebook": "analisis_churn.ipynb",
        "capturas": [
            "Distribución de Churn",
            "Mapa de Calor de Correlación",
            "Evaluación de Modelos"
        ]
    },
    "Desafio 4": {
        "notebook": "desafio_ml.ipynb",
        "capturas": [
            "Análisis de Calidad",
            "Distribución GoodOrBad",
            "Comparación de Modelos"
        ]
    },
    "Desafio 6": {
        "notebook": "Desafio_6_Prediciendo_Ventas.ipynb",
        "capturas": [
            "Serie de tiempo",
            "Descomposición",
            "Predicciones ARIMA"
        ]
    },
    "Desafio 7": {
        "notebook": "desafio_7_preprocesamiento.ipynb",
        "capturas": [
            "Mapa de nulos",
            "Distribución User Rating",
            "Análisis de tipos"
        ]
    },
    "Prueba": {
        "notebook": "prueba_ml.ipynb",
        "capturas": [
            "Distribución de Precios",
            "Análisis por Aerolínea",
            "Métricas de Modelos"
        ]
    }
}


def convertir_notebook_a_html(ruta_notebook):
    """
    Convierte un notebook de Jupyter a HTML usando nbconvert
    """
    print(f"📄 Convirtiendo {ruta_notebook} a HTML...")
    try:
        resultado = subprocess.run(
            ["jupyter", "nbconvert", "--to", "html", str(ruta_notebook)],
            capture_output=True,
            text=True,
            check=True
        )
        html_path = ruta_notebook.with_suffix('.html')
        print(f"✅ HTML generado: {html_path}")
        return html_path
    except subprocess.CalledProcessError as e:
        print(f"❌ Error al convertir: {e.stderr}")
        return None
    except FileNotFoundError:
        print("❌ jupyter nbconvert no encontrado. Instalando...")
        subprocess.run(["pip", "install", "nbconvert"], check=True)
        return convertir_notebook_a_html(ruta_notebook)


def crear_carpeta_screenshots(proyecto):
    """
    Crea una carpeta para almacenar las capturas
    """
    carpeta = Path(proyecto) / "screenshots"
    carpeta.mkdir(exist_ok=True)
    return carpeta


def generar_instrucciones_manuales(proyecto_nombre, config):
    """
    Genera instrucciones para capturar manualmente
    """
    instrucciones = f"""
╔══════════════════════════════════════════════════════════════╗
║  INSTRUCCIONES PARA CAPTURAS - {proyecto_nombre}
╚══════════════════════════════════════════════════════════════╝

📂 Proyecto: {proyecto_nombre}
📓 Notebook: {config['notebook']}

🎯 CAPTURAS RECOMENDADAS:
"""
    for i, captura in enumerate(config['capturas'], 1):
        instrucciones += f"   {i}. {captura}\n"
    
    instrucciones += f"""
📸 CÓMO CAPTURAR:

Opción 1 - VS Code:
   1. Abre el notebook en VS Code
   2. Ejecuta todas las celdas (Ctrl+Shift+P → "Run All")
   3. Para cada gráfico/resultado importante:
      - Haz clic derecho sobre la salida
      - Selecciona "Copy Image" o usa Win+Shift+S
      - Guarda en: {proyecto_nombre}/screenshots/
   
Opción 2 - Jupyter Notebook:
   1. Abre el notebook: jupyter notebook {config['notebook']}
   2. Ejecuta todas las celdas (Cell → Run All)
   3. Usa Win+Shift+S para capturar áreas específicas
   4. Guarda las imágenes con nombres descriptivos

Opción 3 - Jupyter Lab:
   1. Abre el notebook: jupyter lab {config['notebook']}
   2. Ejecuta todas las celdas
   3. Haz clic derecho sobre gráficos → "Save Image As..."

💡 CONSEJOS:
   • Nombra las capturas de forma descriptiva: 
     - 01_distribucion_churn.png
     - 02_correlacion_features.png
     - 03_metricas_modelo.png
   
   • Captura gráficos importantes y tablas de resultados
   • Asegúrate de que el texto sea legible
   • Usa formato PNG para mejor calidad

═══════════════════════════════════════════════════════════════
"""
    return instrucciones


def main():
    print("╔═══════════════════════════════════════════════════════╗")
    print("║  GENERADOR DE CAPTURAS PARA PORTAFOLIO ML            ║")
    print("╚═══════════════════════════════════════════════════════╝\n")
    
    base_path = Path.cwd()
    
    print("📋 Proyectos encontrados:")
    for i, (proyecto, config) in enumerate(PROYECTOS.items(), 1):
        print(f"   {i}. {proyecto}")
    
    print("\n" + "="*60)
    print("OPCIONES:")
    print("="*60)
    print("1. Generar instrucciones para TODOS los proyectos")
    print("2. Generar instrucciones para un proyecto específico")
    print("3. Convertir notebooks a HTML (para captura automática)")
    print("4. Crear carpetas de screenshots")
    print("="*60)
    
    opcion = input("\n👉 Selecciona una opción (1-4): ").strip()
    
    if opcion == "1":
        # Generar instrucciones para todos
        archivo_instrucciones = base_path / "INSTRUCCIONES_CAPTURAS.txt"
        with open(archivo_instrucciones, 'w', encoding='utf-8') as f:
            for proyecto, config in PROYECTOS.items():
                f.write(generar_instrucciones_manuales(proyecto, config))
                f.write("\n\n")
        
        print(f"\n✅ Instrucciones guardadas en: {archivo_instrucciones}")
        print("\n📖 Abre el archivo para ver las instrucciones detalladas.")
        
        # Crear carpetas
        for proyecto in PROYECTOS.keys():
            carpeta = crear_carpeta_screenshots(proyecto)
            print(f"📁 Carpeta creada: {carpeta}")
    
    elif opcion == "2":
        # Proyecto específico
        print("\nProyectos disponibles:")
        proyectos_list = list(PROYECTOS.keys())
        for i, proyecto in enumerate(proyectos_list, 1):
            print(f"   {i}. {proyecto}")
        
        seleccion = int(input("\n👉 Número de proyecto: ")) - 1
        if 0 <= seleccion < len(proyectos_list):
            proyecto = proyectos_list[seleccion]
            config = PROYECTOS[proyecto]
            
            print(generar_instrucciones_manuales(proyecto, config))
            
            # Crear carpeta
            carpeta = crear_carpeta_screenshots(proyecto)
            print(f"\n📁 Carpeta de screenshots lista en: {carpeta}")
    
    elif opcion == "3":
        # Convertir notebooks a HTML
        print("\n🔄 Convirtiendo notebooks a HTML...\n")
        for proyecto, config in PROYECTOS.items():
            notebook_path = base_path / proyecto / config['notebook']
            if notebook_path.exists():
                convertir_notebook_a_html(notebook_path)
            else:
                print(f"⚠️  No se encontró: {notebook_path}")
        
        print("\n✅ Conversión completada!")
        print("💡 Puedes abrir los archivos HTML en un navegador y capturar con Win+Shift+S")
    
    elif opcion == "4":
        # Solo crear carpetas
        print("\n📁 Creando carpetas de screenshots...\n")
        for proyecto in PROYECTOS.keys():
            carpeta = crear_carpeta_screenshots(proyecto)
            print(f"✅ Creada: {carpeta}")
        
        print("\n✅ Carpetas creadas! Ya puedes guardar tus capturas.")
    
    else:
        print("❌ Opción no válida")
    
    print("\n" + "="*60)
    print("🎉 Proceso completado!")
    print("="*60)


if __name__ == "__main__":
    main()
