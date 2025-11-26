#!/bin/bash

# Inicialización. 
URL="https://drive.google.com/uc?export=download&id=1PHWBGuwDHw4ZEIlCbgMTiEUrG8FmlJK2"
PATH_MAIN_PYTHON="ProyectoFUSO/generate_maps.py"
PATH_INDIV_PYTHON="ProyectoFUSO/generate_individual_maps.py"
PATH_GOWALLA_FILES="DatasetsGowalla/"
PATH_OUTPUT_GOWALLA_FILES="ProyectoFUSO/templates/html_files/"
ARCHIVO_ZIP="DatasetsGowalla.zip"
PATH_FILTERED="Filtered/"
ALL_LOC="ALL_LOCATIONS.txt"
REPO_DIR="/home/alumnoimat/ProyectoFUSO"
VENV_DIR="$REPO_DIR/venv_fuso"

# Los 4 ficheros que sí queremos del ZIP
ciudades="ElPaso Glasgow Manchester WashingtonDC"
# # Descargamos el zip desde URL y extraemos el contenido. 
# mkdir -p "$PATH_GOWALLA_FILES"
# wget --no-check-certificate -q --output-document "$ARCHIVO_ZIP" "$URL"
# unzip -qo "$ARCHIVO_ZIP"

# # Creamos las carpetas que vamos a emplear. 
# mkdir -p "$PATH_FILTERED"
# # Valizamos el fichero ALL_LOCATIONS.txt por si ya existía. 
# > "$ALL_LOC"
# # Filtramos todos los ficheros. 
# for ciudad in $ciudades; do

#     fichero="${PATH_GOWALLA_FILES}${ciudad}Gowalla.txt"

#     if [ -f "$fichero" ]; then
#         # filtramos los datos en los ficheros pedidos.
#         cut -f3,4,5 "$fichero" >> "$ALL_LOC" && cut -f1,2,5 $fichero > "$PATH_FILTERED/${ciudad}GowallaFiltered.txt"

#         # Calculamos e imprimimos las estadísticas. 
#         echo "Estadísticas para ${ciudad}.txt"
#         usuarios=$(cut -f1 "$fichero" | sort -n | uniq | wc -l)
#         n_lugares=$(cut -f5 "$fichero" | sort -n | uniq | wc -l)
#         n_filas=$(sort "$fichero" |uniq | wc -l)
#         n_filas_07=$(grep '2010-07' "$fichero" | wc -l)
#         n_filas_08=$(grep '2010-08' "$fichero" | wc -l)

#         # Imprimimos las estadísticas obtenidas. 
#         echo "Numero de usuarios distintos: $usuarios" && echo "Numero de localizaciones distintas: $n_lugares" && echo "Numero de filas distintas completas $n_filas" && echo "Numero de check-ins en 2010-07: $n_filas_07" && echo "Numero de check-ins en 2010-08: $n_filas_08"

#         # Comparamos los resultados obtenidos con los que obtiene el fichero de python. 
#         echo "Estadísticas (fichero python) para ${ciudad}.txt"
#         python3 estadisticas.py "$fichero"
#         echo "---------------------------------------------------"
#     fi
# done

# Activamos el entorno virtual. 
. "$VENV_DIR/bin/activate"

# # Creamos los mapas globales por ciudad. 
# for ciudad in $ciudades; do
#     echo "Generando el mapa general de la ciudad $ciudad"
#     # Llamamos al fichero de python. 
#     python3 "$PATH_MAIN_PYTHON" --input_file "${PATH_GOWALLA_FILES}${ciudad}Gowalla.txt" --city_name "$ciudad" --output_html "${PATH_OUTPUT_GOWALLA_FILES}${ciudad}GowallaMap.html"
# done
# # Creamos los mapas individuales para los usuarios que hemos escogido a mano. 
# echo "Generando el mapa individual para el usuario 667 de ElPaso..."
# python3 "$PATH_INDIV_PYTHON" --user_id "667" --city_name "ElPaso" --input_file "${PATH_GOWALLA_FILES}ElPasoGowalla.txt" --output_html "${PATH_OUTPUT_GOWALLA_FILES}ElPaso_user_667GowallaMap.html"
# echo "Generando el mapa individual para el usuario 268 de Glasgow..."
# python3 "$PATH_INDIV_PYTHON" --user_id "268" --city_name "Glasgow" --input_file "${PATH_GOWALLA_FILES}GlasgowGowalla.txt" --output_html "${PATH_OUTPUT_GOWALLA_FILES}Glasgow_user_268GowallaMap.html"
# echo "Generando el mapa individual para el usuario 332 de Manchester..."
# python3 "$PATH_INDIV_PYTHON" --user_id "332" --city_name "Manchester" --input_file "${PATH_GOWALLA_FILES}ManchesterGowalla.txt" --output_html "${PATH_OUTPUT_GOWALLA_FILES}Manchester_user_332GowallaMap.html"
# echo "Generando el mapa individual para el usuario 22 de WashingtonDC..."
# python3 "$PATH_INDIV_PYTHON" --user_id "22" --city_name "WashingtonDC" --input_file "${PATH_GOWALLA_FILES}WashingtonDCGowalla.txt" --output_html "${PATH_OUTPUT_GOWALLA_FILES}WashingtonDC_user_22GowallaMap.html"

# Creamos los ficheros de los 5 usuarios con mayor número de visitas de cada ciudad. 
for ciudad in $ciudades; do
    echo "Creando los ficheros con los 5 usuarios que más han visitado $ciudad ..."
    # python3 topn_selection_Candela_Tejedo_Raja_Gabriela_Romero_Martin.py --input_file "Filtered/${ciudad}GowallaFiltered.txt" --top 5 --output_file "${ciudad}Gowalla_top5.txt"
    echo "fichero creado con éxito"

    # Leemos linea a linea el fichero obtenido para crear el mapa del usuario. 
    while IFS=$'\t' read -r usuario visitas; do
        echo "Generando el mapa del usuario $usuario en $ciudad..."
        python3 "$PATH_INDIV_PYTHON"  --user_id "$usuario" --city_name "$ciudad" --input_file "${PATH_GOWALLA_FILES}${ciudad}Gowalla.txt" --output_html "${PATH_OUTPUT_GOWALLA_FILES}${ciudad}_user_${usuario}GowallaMap.html"
    done < "${ciudad}Gowalla_top5.txt"
done
