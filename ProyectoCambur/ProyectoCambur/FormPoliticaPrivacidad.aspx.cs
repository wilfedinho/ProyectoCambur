using GUI;
using System;
using System.Text;
using System.Web;

public partial class FormPoliticaPrivacidad : PaginaBase
{
    private const int CantidadSecciones = 6;

    protected void Page_Load(object sender, EventArgs e)
    {
        AplicarTraducciones();

        if (!IsPostBack)
        {
            RenderizarContenido();
        }
    }

    private void AplicarTraducciones()
    {
        lblBtnVolver.Text = Traducir("btn_volver_landing");
        lblTitulo.Text = Traducir("priv_pagina_titulo");
        lblSubtitulo.Text = Traducir("priv_pagina_subtitulo");
        lblLinkTerminos.Text = Traducir("menu_terminos_condiciones");
        lblFooterTexto.Text = Traducir("landing_footer_texto");
    }

    private void RenderizarContenido()
    {
        StringBuilder html = new StringBuilder();
        for (int i = 1; i <= CantidadSecciones; i++)
        {
            string titulo = Traducir("priv_s" + i + "_titulo");
            string texto = Traducir("priv_s" + i + "_texto");

            html.Append("<section class=\"legal-seccion\">")
                .Append("<h2>").Append(HttpUtility.HtmlEncode(titulo)).Append("</h2>")
                .Append("<p>").Append(HttpUtility.HtmlEncode(texto)).Append("</p>")
                .Append("</section>");
        }
        litContenido.Text = html.ToString();
    }
}