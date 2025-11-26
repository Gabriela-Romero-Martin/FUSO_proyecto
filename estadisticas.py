# Importamos las librerías necesarias. 
import sys
import os

# Implementamos las funciones necesarias. 
def lectura_fichero(f) -> tuple[int, int, int, int, int]: 
    '''Función que toma un fichero .txt y lo recorre escribiendo las estadísticas que nos pide el ejercicio. 
    
    Args: 
        f: fichero a recorrer. 
    Returns: 
        n_usuarios (int): número de usuarios distintos del fichero. 
        n_lugares (int): número de lugares distintos del fichero. 
        n_filas (int): número de filas distintas del fichero. 
        n_filas_07 (int): número de filas correspondientes al mes 2010-07. 
        n_filas_08 (int): número de filas correspondientes al mes 2010-08. 
    '''
    # Creamos las variables necesarias. 
    # Para usuarios, lugares, filas queremos los elementos únicos por lo que empleamos un set. 
    usuarios = set()
    lugares = set()
    filas = set()
    n_filas_07 = 0
    n_filas_08 = 0

    for linea in f:                         # Recorremos el fichero linea a linea. 
        linea = linea.strip().split('\t')   # Separamos las columnas. 
        usuarios.add(linea[0])
        lugares.add(linea[4])
        filas.add(str(linea))
        if '2010-07' in linea[1]: 
            n_filas_07 += 1
        if '2010-08' in linea[1]: 
            n_filas_08 += 1
    return len(usuarios), len(lugares), len(filas), n_filas_07, n_filas_08
    
def salida(fichero: str, usuarios: int, lugares: int, filas: int, filas_07: int, filas_08: int) -> None: 
    '''Función que imprime las estadísticas resultantes encontradas. 
    
    Args: 
        fichero (str): nombre del fichero estudiado. 
        usuarios (int): número de usuarios distintos del fichero.
        lugares (int): número de lugares distintos del fichero. 
        filas (int): número de filas distintas del fichero.
        filas_07 (int): número de filas correspondientes al mes 2010-07.
        filas_08 (int): número de filas correspondientes al mes 2010-08.
    '''
    print(f'''Estadísticas para {fichero}
Numero de usuarios distintos: {usuarios}
Numero de localizaciones distintas: {lugares}
Numero de filas distintas completas: {filas}
Numero de check-ins en 2010-07: {filas_07}
Numero de check-ins en 2010-08: {filas_08}
''')

if '__main__' == __name__: 

    # Inicialización. 
    fichero = sys.argv[1]
    
    # Proceso. 
    # Comprobamos si el fichero existe. 
    if not os.path.isfile(fichero): 
        print(f'ERROR: el fichero {fichero} no existe. ')
        sys.exit(1)

    with open(fichero,'r') as f: 
        # Calculamos las estadísticas del fichero. 
        usuarios, lugares, filas, filas_07, filas_08 = lectura_fichero(f)

    # Salida. 
    # Escribimos por partalla los resultados obtenidos. 
    salida(os.path.basename(fichero), usuarios, lugares, filas, filas_07, filas_08)
    
