#!/bin/bash

REPO_URL="https://github.com/pablosanchezp/ProyectoFUSO.git"
REPO_DIR="/home/alumnoimat/ProyectoFUSO"
VENV_DIR="$REPO_DIR/venv_fuso"

# 1. clonamos el repositorio
if [ ! -d "$REPO_DIR" ]; then
    git clone "$REPO_URL" "$REPO_DIR"
fi

cd "$REPO_DIR" # entramos al proyecto


# 2. Creamos el entorno virtual si no existe
if [ ! -d "$VENV_DIR" ]; then
    python3 -m venv "$VENV_DIR"
fi


# 3. Activamos el entorno virtual e instalamos requirements
. "$VENV_DIR/bin/activate" # usamos '.' en lugar de 'source' para que sea compatible con Alpine

pip install -r requirements.txt  # instalamos los paquetes necesarios desde el txt creado


# 4. Lanzamos la aplicacion Flask (main.py)
python3 main.py