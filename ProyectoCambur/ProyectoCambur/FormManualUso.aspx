<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FormManualUso.aspx.cs" Inherits="FormManualUso" %>
<%@ Register Src="~/UserControls/HeaderUsuario.ascx" TagPrefix="uc" TagName="HeaderUsuario" %>
<%@ Register Src="~/UserControls/SidebarNavegacion.ascx" TagPrefix="uc" TagName="SidebarNavegacion" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Cambur — Manual de uso</title>
    <link href="EstilosPaginas/Shared.css"            rel="stylesheet" type="text/css"/>
    <link href="EstilosPaginas/HeaderUsuario.css"      rel="stylesheet" type="text/css"/>
    <link href="EstilosPaginas/SidebarNavegacion.css"  rel="stylesheet" type="text/css"/>
    <link href="EstilosPaginas/FormManualUso.css"      rel="stylesheet" type="text/css"/>
</head>
<body>
    <form id="form1" runat="server">

        <input type="checkbox" id="chkMenuMovil" class="chk-menu-movil" />
        <label for="chkMenuMovil" class="btn-menu-movil" aria-label='<%= Traducir("aria_abrir_menu") %>'>☰</label>
        <label for="chkMenuMovil" class="overlay-menu-movil"></label>

        <aside class="sidebar">
            <div class="sidebar-logo">
                <div class="logotype">CAM<span>BUR</span></div>
                <div class="tagline"><%= Traducir("menu_manual_uso") %></div>
            </div>
            <uc:SidebarNavegacion ID="ucSidebarNavegacion" runat="server" PaginaActual="manual_uso" />
            <div class="sidebar-footer">
                <a href="FormLanding.aspx" class="nav-item nav-landing"><span>🏢</span> <asp:Label ID="lblMenuLandingSidebar" runat="server" Text="" /></a>
                <a href="FormCambiarIdioma.aspx" class="nav-item"><span>🌐</span> <%= Traducir("menu_cambiar_idioma") %></a>
                <a href="FormManualUso.aspx" class="nav-item active"><span>📖</span> <%= Traducir("menu_manual_uso") %></a>
                <a href="FormCambiarClave.aspx" class="nav-item"><span>🔑</span> <%= Traducir("menu_cambiar_clave") %></a>
                <a href="FormLogout.aspx" class="nav-item nav-logout"><span>🚪</span> <%= Traducir("menu_cerrar_sesion") %></a>
            </div>
        </aside>

        <div class="main-wrap">

            <header class="top-header">
                <div class="header-title">
                    <span class="header-section"><%= Traducir("menu_manual_uso") %></span>
                </div>
                <uc:HeaderUsuario ID="ucHeaderUsuario" runat="server" />
            </header>

            <main class="manual-contenedor">
                <div class="manual-encabezado">
                    <h1><asp:Label ID="lblManualTitulo" runat="server" Text="" /></h1>
                    <p><asp:Label ID="lblManualSubtitulo" runat="server" Text="" /></p>
                </div>

                <nav class="manual-indice">
                    <h2><asp:Label ID="lblIndiceTitulo" runat="server" Text="" /></h2>
                    <asp:Literal ID="litIndice" runat="server" />
                </nav>

                <div class="manual-cuerpo">
                    <asp:Literal ID="litContenido" runat="server" />
                </div>
            </main>

        </div>

        <script type="text/javascript">
            (function () {
                var params = new URLSearchParams(window.location.search);
                var seccion = params.get("seccion");
                if (seccion) {
                    var destino = document.getElementById("seccion_" + seccion);
                    if (destino) {
                        window.setTimeout(function () {
                            destino.scrollIntoView({ behavior: "smooth", block: "start" });
                            destino.classList.add("manual-seccion-resaltada");
                        }, 50);
                    }
                }
            })();
        </script>

    </form>
</body>
</html>
