#!/bin/bash

# Inicialización. 
URL="https://drive.google.com/uc?export=download&id=1PHWBGuwDHw4ZEIlCbgMTiEUrG8FmlJK2"
PATH_MAIN_PYTHON="ProyectoFUSO/generate_maps.py"
PATH_GOWALLA_FILES="DatasetsGowalla/"
PATH_OUTPUT_GOWALLA_FILES="ProyectoFUSO/templates/html_files/"
ARCHIVO_ZIP="DatasetsGowalla.zip"
PATH_FILTERED="Filtered/"
ALL_LOC="ALL_LOCATIONS.txt"
REPO_DIR="/home/alumnoimat/ProyectoFUSO"
VENV_DIR="$REPO_DIR/venv_fuso"

# Proceso. 
# Descargamos el zip desde URL y extraemos el contenido. 
mkdir -p "$PATH_GOWALLA_FILES"
wget --no-check-certificate -q --output-document "$ARCHIVO_ZIP" "$URL"
unzip "$ARCHIVO_ZIP" -d "$PATH_GOWALLA_FILES"

# Creamos las carpetas que vamos a emplear. 
mkdir -p "$PATH_FILTERED"
# Valizamos el fichero ALL_LOCATIONS.txt por si ya existía. 
> "$ALL_LOC"
# Filtramos todos los ficheros. 
for fichero in "$PATH_GOWALLA_FILES"/*.txt;do
    # Separamos el nombre de la ciudad para crear su propio txt. 
    ciudad=$(basename "$fichero" .txt)
    # filtramos los datos en los ficheros pedidos.
    cut -f3,4,5 "$fichero" >> "$ALL_LOC" && cut -f1,2,5 $fichero > "$PATH_FILTERED/${ciudad}Filtered.txt"

    # Calculamos e imprimimos las estadísticas. 
    echo "Estadísticas para ${ciudad}.txt"
    usuarios=$(cut -f1 "$fichero" | sort -u | wc -l)
    n_lugares=$(cut -f5 "$fichero" | sort -u | wc -l)
    n_filas=$(wc -l < "$fichero" | sort -u | wc -l)
    n_filas_07=$(grep '2010-07' "$fichero" | wc -l)
    n_filas_08=$(grep '2010-08' "$fichero" | wc -l)

    # Imprimimos las estadísticas obtenidas. 
    echo "Numero de usuarios distintos: $usuarios" && echo "Numero de localizaciones distintas: $n_lugares" && echo "Numero de filas distintas completas $n_filas" && echo "Numero de check-ins en 2010-07: $n_filas_07" && echo "Numero de check-ins en 2010-08: $n_filas_08"

    # Comparamos los resultados obtenidos con los que obtiene el fichero de python. 
    echo "Estadísticas (fichero python) para ${ciudad}.txt"
    python3 estadisticas.py "$fichero"
    echo "---------------------------------------------------"
done

# Activamos el entorno virtual. 
. "$VENV_DIR/bin/activate"

# llamamos al código para general el mapa global. 
for ciudad in ElPaso Glasgow Manchester WashingtonDC; do
    echo "Generando el mapa general de la ciudad $ciudad"
    # Llamamos al fichero de python. 
    python3 "$PATH_MAIN_PYTHON" --input_file "$input_file" --city_name "$ciudad"
done
