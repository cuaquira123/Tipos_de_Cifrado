using System;
using Cifrado_Cesar.Models;
using System.Web.UI;

namespace Cifrado_Cesar
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Inicializar valores por defecto
                txtDesplazamiento.Text = "3";
                pnlResultado.Visible = false;
                ActualizarInterfazAlgoritmo();
            }
        }

        protected void ddlAlgoritmo_SelectedIndexChanged(object sender, EventArgs e)
        {
            ActualizarInterfazAlgoritmo();
        }

        private void ActualizarInterfazAlgoritmo()
        {
            string algoritmo = ddlAlgoritmo.SelectedValue;

            // Mostrar/ocultar paneles según el algoritmo
            pnlDesplazamiento.Visible = (algoritmo == "cesar");
            pnlClave.Visible = (algoritmo == "vigenere" || algoritmo == "xor");

            // Actualizar texto de ayuda
            if (algoritmo == "vigenere")
            {
                lblAyudaClave.Text = "Usa solo letras (A-Z)";
                txtClave.Text = "CLAVE"; // Valor por defecto
            }
            else if (algoritmo == "xor")
            {
                lblAyudaClave.Text = "Puede usar cualquier caracter";
                txtClave.Text = "miClave123"; // Valor por defecto
            }
            else
            {
                txtClave.Text = "";
            }
        }

        protected void btnProcesar_Click(object sender, EventArgs e)
        {
            ProcesarTexto();
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            // Limpiar campos pero mantener la selección del algoritmo
            txtTexto.Text = "";
            txtDesplazamiento.Text = "3";
            txtClave.Text = "";
            rblAccion.Items[0].Selected = true;
            pnlResultado.Visible = false;
            ActualizarInterfazAlgoritmo();
        }

        private void ProcesarTexto()
        {
            try
            {
                // Validar entrada básica
                if (string.IsNullOrWhiteSpace(txtTexto.Text))
                {
                    MostrarError("Por favor, ingresa un texto para procesar.");
                    return;
                }

                string algoritmo = ddlAlgoritmo.SelectedValue;
                string accion = rblAccion.SelectedValue;
                string textoProcesado = "";
                string infoAlgoritmo = ddlAlgoritmo.SelectedItem.Text;
                string infoAdicional = "";

                // Procesar según el algoritmo seleccionado
                switch (algoritmo)
                {
                    case "cesar":
                        textoProcesado = ProcesarCesar(accion);
                        infoAdicional = $"Desplazamiento: {txtDesplazamiento.Text}";
                        break;

                    case "atbash":
                        textoProcesado = ProcesarAtbash(accion);
                        infoAdicional = "Método: Inversión alfabética";
                        break;

                    case "vigenere":
                        textoProcesado = ProcesarVigenere(accion);
                        infoAdicional = $"Clave: {txtClave.Text}";
                        break;

                    case "xor":
                        textoProcesado = ProcesarXOR(accion);
                        infoAdicional = $"Clave: {txtClave.Text}";
                        break;
                }

                // Mostrar resultados
                MostrarResultados(txtTexto.Text, textoProcesado, accion, infoAlgoritmo, infoAdicional);
            }
            catch (Exception ex)
            {
                MostrarError($"Error al procesar el texto: {ex.Message}");
            }
        }

        private string ProcesarCesar(string accion)
        {
            if (!int.TryParse(txtDesplazamiento.Text, out int desplazamiento) ||
                desplazamiento < 1 || desplazamiento > 25)
            {
                throw new Exception("El desplazamiento debe ser un número entre 1 y 25.");
            }

            CifradoCesar cifrador = new CifradoCesar(desplazamiento);
            return (accion == "cifrar") ? cifrador.Cifrar(txtTexto.Text) : cifrador.Descifrar(txtTexto.Text);
        }

        private string ProcesarAtbash(string accion)
        {
            CifradoAtbash cifrador = new CifradoAtbash();
            return (accion == "cifrar") ? cifrador.Cifrar(txtTexto.Text) : cifrador.Descifrar(txtTexto.Text);
        }

        private string ProcesarVigenere(string accion)
        {
            if (string.IsNullOrWhiteSpace(txtClave.Text))
            {
                throw new Exception("Por favor, ingresa una clave para Vigenère.");
            }

            CifradoVigenere cifrador = new CifradoVigenere();
            return (accion == "cifrar") ?
                cifrador.Cifrar(txtTexto.Text, txtClave.Text) :
                cifrador.Descifrar(txtTexto.Text, txtClave.Text);
        }

        private string ProcesarXOR(string accion)
        {
            if (string.IsNullOrWhiteSpace(txtClave.Text))
            {
                throw new Exception("Por favor, ingresa una clave para XOR.");
            }

            CifradoXOR cifrador = new CifradoXOR();
            return (accion == "cifrar") ?
                cifrador.Cifrar(txtTexto.Text, txtClave.Text) :
                cifrador.Descifrar(txtTexto.Text, txtClave.Text);
        }

        private void MostrarResultados(string textoOriginal, string textoProcesado, string accion, string algoritmo, string infoAdicional)
        {
            lblOriginal.Text = Server.HtmlEncode(textoOriginal);
            lblResultado.Text = Server.HtmlEncode(textoProcesado);
            lblAlgoritmo.Text = algoritmo;
            lblDesplazamiento.Text = infoAdicional;
            lblAccion.Text = (accion == "cifrar") ? "Cifrado" : "Descifrado";
            pnlResultado.Visible = true;

            // Scroll suave hasta los resultados
            ScriptManager.RegisterStartupScript(this, this.GetType(), "scrollToResult",
                "setTimeout(function() { document.getElementById('" + pnlResultado.ClientID + "').scrollIntoView({ behavior: 'smooth' }); }, 100);", true);
        }

        private void MostrarError(string mensaje)
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "alertScript",
                $"alert('{mensaje.Replace("'", "\\'")}');", true);
        }
    }
}