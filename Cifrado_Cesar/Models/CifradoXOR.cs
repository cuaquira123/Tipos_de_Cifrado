using System;
using System.Text;

namespace Cifrado_Cesar.Models
{
    public class CifradoXOR
    {
        public string Cifrar(string texto, string clave)
        {
            return ProcesarXOR(texto, clave);
        }

        public string Descifrar(string texto, string clave)
        {
            return ProcesarXOR(texto, clave); // El mismo proceso
        }

        private string ProcesarXOR(string texto, string clave)
        {
            if (string.IsNullOrEmpty(texto) || string.IsNullOrEmpty(clave))
                return texto;

            StringBuilder resultado = new StringBuilder();
            for (int i = 0; i < texto.Length; i++)
            {
                resultado.Append((char)(texto[i] ^ clave[i % clave.Length]));
            }
            return resultado.ToString();
        }
    }
}