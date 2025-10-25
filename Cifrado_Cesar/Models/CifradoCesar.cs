using System;

namespace Cifrado_Cesar.Models
{
    public class CifradoCesar
    {
        private int desplazamiento;

        public CifradoCesar(int desplazamiento = 3)
        {
            this.desplazamiento = desplazamiento;
        }

        public string Cifrar(string texto)
        {
            return ProcesarTexto(texto, desplazamiento);
        }

        public string Descifrar(string textoCifrado)
        {
            return ProcesarTexto(textoCifrado, -desplazamiento);
        }

        private string ProcesarTexto(string texto, int desplazamiento)
        {
            string resultado = "";

            foreach (char caracter in texto)
            {
                if (char.IsLetter(caracter))
                {
                    char baseChar = char.IsUpper(caracter) ? 'A' : 'a';
                    char nuevoCaracter = (char)(((caracter - baseChar + desplazamiento + 26) % 26) + baseChar);
                    resultado += nuevoCaracter;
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