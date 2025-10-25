using System;

namespace Cifrado_Cesar.Models
{
    public class CifradoVigenere
    {
        public string Cifrar(string texto, string clave)
        {
            return ProcesarTexto(texto, clave, true);
        }

        public string Descifrar(string texto, string clave)
        {
            return ProcesarTexto(texto, clave, false);
        }

        private string ProcesarTexto(string texto, string clave, bool cifrar)
        {
            if (string.IsNullOrEmpty(texto))
                return string.Empty;

            if (string.IsNullOrEmpty(clave))
                return texto;

            clave = clave.ToUpper();
            string resultado = "";
            int claveIndex = 0;

            foreach (char caracter in texto)
            {
                if (char.IsLetter(caracter))
                {
                    char baseChar = char.IsUpper(caracter) ? 'A' : 'a';
                    int desplazamiento = clave[claveIndex % clave.Length] - 'A';

                    if (!cifrar)
                        desplazamiento = 26 - desplazamiento;

                    char nuevoCaracter = (char)(((caracter - baseChar + desplazamiento + 26) % 26) + baseChar);
                    resultado += nuevoCaracter;

                    claveIndex++;
                }
                else
                {
                    resultado += caracter;
                }
            }
            return resultado;
        }
    }
}