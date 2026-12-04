using BE;
using BLL;
using GUI;
using SERVICIOS;
using System;

public partial class HeaderUsuario : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!GestorSesion.EstaAutenticado) return;

        Psicologo psicologoActual = GestorSesion.PsicologoActual;

        lblNombreProfesional.Text = psicologoActual.Nombre + " " + psicologoActual.Apellido;
        lblRolActual.Text = psicologoActual.RolPermiso;
        lblIniciales.Text = ObtenerIniciales(psicologoActual.Nombre, psicologoActual.Apellido);

        PaginaBase paginaBase = Page as PaginaBase;
        ddlIdiomaHeader.ToolTip = paginaBase != null ? paginaBase.Traducir("tooltip_cambiar_idioma_header") : "Cambiar idioma";

        if (!IsPostBack)
        {
            CargarIdiomas(psicologoActual);
        }
    }

    private void CargarIdiomas(Psicologo psicologoActual)
    {
        GestorIdioma gestorIdioma = new GestorIdioma();

        ddlIdiomaHeader.Items.Clear();
        foreach (Idioma idioma in gestorIdioma.ObtenerTodos())
        {
            if (!idioma.IsDisponible && idioma.NombreIdioma != psicologoActual.Idioma)
            {
           
                continue;
            }

            ddlIdiomaHeader.Items.Add(new System.Web.UI.WebControls.ListItem(idioma.NombreIdioma, idioma.NombreIdioma));
        }

        System.Web.UI.WebControls.ListItem itemActual = ddlIdiomaHeader.Items.FindByValue(psicologoActual.Idioma);
        if (itemActual != null)
        {
            ddlIdiomaHeader.ClearSelection();
            itemActual.Selected = true;
        }
    }

    protected void ddlIdiomaHeader_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (!GestorSesion.EstaAutenticado) return;

        string nuevoIdioma = ddlIdiomaHeader.SelectedValue;
        if (string.IsNullOrEmpty(nuevoIdioma) || nuevoIdioma == GestorSesion.PsicologoActual.Idioma)
        {
            return;
        }

        try
        {
            Psicologo psicologoActualizado = new GestorPsicologo().CambiarIdioma(GestorSesion.PsicologoActual.IdPsicologo, nuevoIdioma);
            GestorSesion.Login(psicologoActualizado);
        }
        catch (ExcepcionTraducible)
        {
  
        }

   
        Response.Redirect(Request.Url.PathAndQuery);
    }

    private string ObtenerIniciales(string nombre, string apellido)
    {
        string inicialNombre = string.IsNullOrEmpty(nombre) ? "" : nombre.Substring(0, 1);
        string inicialApellido = string.IsNullOrEmpty(apellido) ? "" : apellido.Substring(0, 1);
        return (inicialNombre + inicialApellido).ToUpper();
    }
}