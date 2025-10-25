using System;

namespace Cifrado_Cesar.Models
{
    public class CifradoAtbash
    {
        public string Cifrar(string texto)
        {
            return ProcesarTexto(texto);
        }

        public string Descifrar(string texto)
        {
            return ProcesarTexto(texto); // Es el mismo proceso
        }

        private string ProcesarTexto(string texto)
        {
            if (string.IsNullOrEmpty(texto))
                return string.Empty;

            string resultado = "";
            foreach (char caracter in texto)
            {
                if (char.IsLetter(caracter))
                {
                    char baseChar = char.IsUpper(caracter) ? 'A' : 'a';
                    char nuevoCaracter = (char)('Z' - (caracter - baseChar));
                    if (!char.IsUpper(caracter))
                        nuevoCaracter = char.ToLower(nuevoCaracter);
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