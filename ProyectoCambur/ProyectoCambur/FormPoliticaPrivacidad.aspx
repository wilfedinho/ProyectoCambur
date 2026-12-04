<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FormPoliticaPrivacidad.aspx.cs" Inherits="FormPoliticaPrivacidad" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Cambur — Política de Privacidad y Seguridad</title>
    <link href="EstilosPaginas/FormLegal.css" rel="stylesheet" type="text/css"/>
</head>
<body>
    <form id="form1" runat="server">

        <header class="legal-header">
            <div class="legal-header-inner">
                <div class="landing-logo">
                    <div class="logotype">CAM<span>BUR</span></div>
                    <div class="landing-tagline">CZ Consulting</div>
                </div>
                <a href="FormLanding.aspx" class="btn-volver-legal">
                    <asp:Label ID="lblBtnVolver" runat="server" Text="" />
                </a>
            </div>
        </header>

        <main class="legal-contenedor">
            <h1><asp:Label ID="lblTitulo" runat="server" Text="" /></h1>
            <p class="legal-subtitulo"><asp:Label ID="lblSubtitulo" runat="server" Text="" /></p>

            <asp:Literal ID="litContenido" runat="server" />

            <a href="FormTerminosCondiciones.aspx" class="legal-link-cruzado">
                <asp:Label ID="lblLinkTerminos" runat="server" Text="" />
            </a>
        </main>

        <footer class="legal-footer">
            <div class="logotype">CAM<span>BUR</span></div>
            <p><asp:Label ID="lblFooterTexto" runat="server" Text="" /></p>
        </footer>

    </form>
</body>
</html>
