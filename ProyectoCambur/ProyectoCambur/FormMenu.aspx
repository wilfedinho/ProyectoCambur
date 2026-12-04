<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FormMenu.aspx.cs" Inherits="FormMenu" %>

<%@ Register Src="~/UserControls/HeaderUsuario.ascx" TagPrefix="uc" TagName="HeaderUsuario" %>
<%@ Register Src="~/UserControls/AyudaRapida.ascx" TagPrefix="uc" TagName="AyudaRapida" %>
<%@ Register Src="~/UserControls/SidebarNavegacion.ascx" TagPrefix="uc" TagName="SidebarNavegacion" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Cambur — Menú</title>
    <link href="EstilosPaginas/Shared.css" rel="stylesheet" type="text/css" />
    <link href="EstilosPaginas/HeaderUsuario.css" rel="stylesheet" type="text/css" />
    <link href="EstilosPaginas/SidebarNavegacion.css" rel="stylesheet" type="text/css" />
    <link href="EstilosPaginas/MenuRoles.css" rel="stylesheet" type="text/css" />
    <link href="EstilosPaginas/FormMenu.css" rel="stylesheet" type="text/css" />
    <link href="EstilosPaginas/AyudaRapida.css"      rel="stylesheet" type="text/css"/>
</head>
<body>
    <form id="form1" runat="server">

        <input type="checkbox" id="chkMenuMovil" class="chk-menu-movil" />
        <label for="chkMenuMovil" class="btn-menu-movil" aria-label='<%= Traducir("aria_abrir_menu") %>'>☰</label>
        <label for="chkMenuMovil" class="overlay-menu-movil"></label>

        <aside class="sidebar">
            <div class="sidebar-logo">
                <div class="logotype">CAM<span>BUR</span></div>
                <asp:Label ID="lblTaglineSidebar" runat="server" CssClass="tagline" Text="" />
            </div>
            <uc:SidebarNavegacion ID="ucSidebarNavegacion" runat="server" PaginaActual="inicio" />
            <div class="sidebar-footer">
                <a href="FormLanding.aspx" class="nav-item nav-landing"><span>🏢</span>
                    <asp:Label ID="lblMenuLandingSidebar" runat="server" Text="" /></a>
                <a href="FormCambiarIdioma.aspx" class="nav-item"><span>🌐</span> <%= Traducir("menu_cambiar_idioma") %></a>
                <a href="FormManualUso.aspx" class="nav-item"><span>📖</span> <%= Traducir("menu_manual_uso") %></a>
                <a href="FormCambiarClave.aspx" class="nav-item"><span>🔑</span> <%= Traducir("menu_cambiar_clave") %></a>
                <a href="FormLogout.aspx" class="nav-item nav-logout"><span>🚪</span> <%= Traducir("menu_cerrar_sesion") %></a>
            </div>
        </aside>

        <div class="main-wrap">

            <header class="top-header">
                <div class="header-title">
                    <asp:Label ID="lblHeaderSeccion" runat="server" CssClass="header-section" Text="" />
                    <span class="header-sep">/</span>
                    <asp:Label ID="lblHeaderPagina" runat="server" CssClass="header-page" Text="" />
                </div>
                <uc:AyudaRapida ID="ucAyudaRapida" runat="server" ClaveAyuda="menu" />
                <uc:HeaderUsuario ID="ucHeaderUsuario" runat="server" />
            </header>

            <div class="page-content">

                <div class="rol-banner">
                    <div>
                        <asp:Label ID="lblBienvenida" runat="server" CssClass="rol-banner-titulo" Text="" />
                        <asp:Label ID="lblBannerSub" runat="server" CssClass="rol-banner-sub" Text="" />
                    </div>
                </div>
                <asp:PlaceHolder ID="phSecciones" runat="server" />

                <asp:Panel ID="pnlSinPermisos" runat="server" Visible="false" CssClass="content-card mt-24">
                    <p class="card-subtitle">
                        <asp:Label ID="lblSinPermisos" runat="server" Text="" /></p>
                </asp:Panel>

            </div>
        </div>

    </form>
</body>
</html>
