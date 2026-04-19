#include <iostream>

using namespace std;


extern "C" void ConvertirABinario(int numero, char* buffer);

int main() {
    int n;
    char binario[33]; // Arreglo para 32 caracteres (ceros y unos) + el cierre nulo

    // Pedimos el dato con C
    cout << "Ingresa el valor entero: ";
    cin >> n;

    // Llamamos a tu código ensamblador y le pasamos la variable y el arreglo vacío
    ConvertirABinario(n, binario);

    // Imprimimos el resultado que el ensamblador nos rellenó
    cout << "El valor binario es: \"" << binario << "\"" << endl;

    return 0;
}