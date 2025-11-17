#!/bin/sh
paquetes='python3 python3-dev git nano sudo bash gcc g++ musl-dev linux-headers wget curl htop'

for paquete in $paquetes
    do
    # Primero debemos comprobar si el paquete existe: 
    if apk list --installed | grep -qw "$paquete" ; then   # Si el paquete ya está instalado mostramos el mensaje. 
        echo "El paquete $paquete ya esta instalado. "
    else                                                # De lo contrario lo instalamos. 
        echo "Instalando el paquete $paquete. "
        apk add "$paquete"
    fi

done

# Para el paquete libc-dev no debemos comprobar si está instalado, por lo que lo tratamos a parte. 
echo "Instalando el fichero libc-dev. "
apk add libc-dev

echo "Todos los paquetes se han instalado correctamente. "