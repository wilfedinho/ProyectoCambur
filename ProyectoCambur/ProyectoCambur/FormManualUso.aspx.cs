using GUI;
using SERVICIOS;
using System;
using System.Collections.Generic;
using System.Text;
using System.Web;

public partial class FormManualUso : PaginaBase
{
    private class SeccionManual
    {
        public string Clave;
        public string Grupo;
        public SeccionManual(string clave, string grupo) { Clave = clave; Grupo = grupo; }
    }

    private static readonly List<SeccionManual> Secciones = new List<SeccionManual>
    {
        new SeccionManual("introduccion",        "generales"),
        new SeccionManual("menu",                 "generales"),
        new SeccionManual("dashboard",             "generales"),
        new SeccionManual("cambiar_idioma",        "generales"),
        new SeccionManual("cambiar_clave",         "generales"),

        new SeccionManual("registrar_paciente",    "clinica"),
        new SeccionManual("abm_pacientes",         "clinica"),
        new SeccionManual("perfilacion_paciente",  "clinica"),
        new SeccionManual("realizar_consulta",     "clinica"),
        new SeccionManual("abm_consultas",         "clinica"),
        new SeccionManual("modificar_consulta",    "clinica"),
        new SeccionManual("generar_historial",     "clinica"),
        new SeccionManual("resumen_ia",            "clinica"),
        new SeccionManual("linea_temporal",        "clinica"),

        new SeccionManual("informe_derivacion",    "informes"),
        new SeccionManual("auditoria_informe",     "informes"),

        new SeccionManual("gestionar_suscripcion", "suscripcion"),

        new SeccionManual("abm_profesionales",     "administracion"),
        new SeccionManual("gestionar_permisos",    "administracion"),
        new SeccionManual("gestionar_idiomas",     "administracion"),
        new SeccionManual("backup_restore",        "administracion"),
        new SeccionManual("auditoria_bitacora",    "administracion"),
        new SeccionManual("digito_verificador",    "administracion"),
        new SeccionManual("exportar_reporte",      "administracion"),
    };

    private static readonly string[] OrdenGrupos =
        { "generales", "clinica", "informes", "suscripcion", "administracion" };

    private static readonly Dictionary<string, string> ClaveTituloGrupo = new Dictionary<string, string>
    {
        { "generales",      "manual_grupo_generales" },
        { "clinica",        "manual_grupo_clinica" },
        { "informes",       "manual_grupo_informes" },
        { "suscripcion",    "manual_grupo_suscripcion" },
        { "administracion", "manual_grupo_administracion" },
    };

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!GestorSesion.EstaAutenticado)
        {
            Response.Redirect("FormLogin.aspx");
            return;
        }

        AplicarTraducciones();

        if (!IsPostBack)
        {
            RenderizarIndiceYContenido();
        }
    }

    private void AplicarTraducciones()
    {
        lblMenuLandingSidebar.Text = Traducir("nav_landing");
        lblManualTitulo.Text = Traducir("manual_pagina_titulo");
        lblManualSubtitulo.Text = Traducir("manual_pagina_subtitulo");
        lblIndiceTitulo.Text = Traducir("manual_indice_titulo");
    }

    private void RenderizarIndiceYContenido()
    {
        StringBuilder indice = new StringBuilder();
        StringBuilder contenido = new StringBuilder();

        foreach (string grupo in OrdenGrupos)
        {
            string tituloGrupo = Traducir(ClaveTituloGrupo[grupo]);

            indice.Append("<div class=\"manual-indice-grupo\">")
                  .Append("<h3>").Append(HttpUtility.HtmlEncode(tituloGrupo)).Append("</h3>")
                  .Append("<ul>");

            contenido.Append("<h2 class=\"manual-grupo-titulo\">")
                     .Append(HttpUtility.HtmlEncode(tituloGrupo)).Append("</h2>");

            foreach (SeccionManual seccion in Secciones)
            {
                if (seccion.Grupo != grupo) continue;

                string titulo = Traducir("manual_" + seccion.Clave + "_titulo");
                string texto = Traducir("manual_" + seccion.Clave + "_texto");

                indice.Append("<li><a href=\"#seccion_").Append(seccion.Clave).Append("\">")
                      .Append(HttpUtility.HtmlEncode(titulo)).Append("</a></li>");

                contenido.Append("<section id=\"seccion_").Append(seccion.Clave)
                         .Append("\" class=\"manual-seccion\">")
                         .Append("<h3>").Append(HttpUtility.HtmlEncode(titulo)).Append("</h3>")
                         .Append("<p>").Append(HttpUtility.HtmlEncode(texto)).Append("</p>")
                         .Append("</section>");
            }

            indice.Append("</ul></div>");
        }

        litIndice.Text = indice.ToString();
        litContenido.Text = contenido.ToString();
    }
}
