# Importamos las librerías necesarias. 
import argparse

# Creamos las funciones necesarias. 
def parse_args():
    '''Función con la cuál obtenemos los argumentos recibidos al llamar al fichero devolviendo los valores recibidos. 
    
    Returns: 
        parser.parse_args() (argparse.Namespace): objeto cuyos atributos son los argumentos definidos. 
    '''
    parser = argparse.ArgumentParser() 
    parser.add_argument("--input_file", type=str, required=True)
    parser.add_argument("--top", type=int, required=True)
    parser.add_argument("--output_file", type=str, required=True)
    return parser.parse_args()

def leer_fichero(f_in: str, n: int, f_out: str):
    ''''''
    usuarios = {}   # diccionario que almacena usuarios y sus visitas realizadas. 
    with open(f_in, 'r') as f_i: 
        for linea in f_i: 
            linea = linea.strip().split('\t')
            usuario = linea[0]

            # Añadimos el usuario si no esta, si lo esta aumentamos su número de visitas. 
            usuarios[usuario] = usuarios.get(usuario, 0) + 1

    # Una vez creado el diccionario lo ordenamos, creamos una lisat de tuplas (usuario, n_visitas) y nos uqedamos con los n primeros. 
    user_ordenados = sorted(usuarios.items(), key=lambda x: x[1], reverse=True)[:n]

    # Escribimos los datos en un nuevo fichero. 
    with open(f_out, 'w') as f_o: 
        for tupla in user_ordenados: 
            f_o.write(f'{tupla[0]}\t{tupla[1]}\n')
    



if __name__ == '__main__': 
    # Inicialización. 
    # Obtenemos los argumentos recibidos. 
    args = parse_args()

    # Proceso. 
    leer_fichero(args.input_file, args.top, args.output_file)