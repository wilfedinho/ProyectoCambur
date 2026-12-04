<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FormDigitoVerificador.aspx.cs" Inherits="FormDigitoVerificador" %>
<%@ Register Src="~/UserControls/HeaderUsuario.ascx" TagPrefix="uc" TagName="HeaderUsuario" %>
<%@ Register Src="~/UserControls/AyudaRapida.ascx" TagPrefix="uc" TagName="AyudaRapida" %>
<%@ Register Src="~/UserControls/SidebarNavegacion.ascx" TagPrefix="uc" TagName="SidebarNavegacion" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Cambur — Integridad del sistema</title>
    <link href="EstilosPaginas/Shared.css"                rel="stylesheet" type="text/css"/>
    <link href="EstilosPaginas/HeaderUsuario.css"         rel="stylesheet" type="text/css"/>
    <link href="EstilosPaginas/SidebarNavegacion.css"     rel="stylesheet" type="text/css"/>
    <link href="EstilosPaginas/FormDigitoVerificador.css" rel="stylesheet" type="text/css"/>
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
            <uc:SidebarNavegacion ID="ucSidebarNavegacion" runat="server" PaginaActual="integridad" />
            <div class="sidebar-footer">
                <a href="FormLanding.aspx" class="nav-item nav-landing"><span>🏢</span> <asp:Label ID="lblMenuLandingSidebar" runat="server" Text="" /></a>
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
                <uc:AyudaRapida ID="ucAyudaRapida" runat="server" ClaveAyuda="digito_verificador" />
                <uc:HeaderUsuario ID="ucHeaderUsuario" runat="server" />
            </header>

            <div class="page-content">

                <asp:Label ID="lblMensaje" runat="server" Visible="false" />

                <div class="carga-overlay" id="cargaOverlay" style="display:none;">
                    <div class="carga-card">
                        <div class="carga-spinner"></div>
                        <p class="carga-titulo"><asp:Label ID="lblCargaTitulo" runat="server" Text="" /></p>
                        <p class="carga-subtitulo"><asp:Label ID="lblCargaSubtitulo" runat="server" Text="" /></p>
                    </div>
                </div>

                <asp:Panel ID="pnlSinInconsistencias" runat="server" CssClass="estado-card estado-ok" Visible="false">
                    <span class="estado-icono">✅</span>
                    <div>
                        <div class="estado-titulo"><asp:Label ID="lblTituloSinInconsistencias" runat="server" Text="Sin inconsistencias detectadas" /></div>
                        <div class="estado-sub"><asp:Label ID="lblSubtituloSinInconsistencias" runat="server" Text="Todos los dígitos verificadores (DVH/DVV) y conteos de registros coinciden con lo esperado." /></div>
                    </div>
                </asp:Panel>

                <asp:Panel ID="pnlConInconsistencias" runat="server" CssClass="content-card" Visible="false">
                    <div class="card-header">
                        <h2 class="card-title"><asp:Label ID="lblTituloConInconsistencias" runat="server" Text="⚠️ Inconsistencias detectadas" /></h2>
                        <p class="card-subtitle"><asp:Label ID="lblSubtituloConInconsistencias" runat="server" Text="Se detectaron cambios en la base de datos que no coinciden con lo registrado por el sistema." /></p>
                    </div>

                    <ul class="lista-inconsistencias">
                        <asp:Repeater ID="rptInconsistencias" runat="server">
                            <ItemTemplate>
                                <li><%# Container.DataItem %></li>
                            </ItemTemplate>
                        </asp:Repeater>
                    </ul>
                </asp:Panel>

                <div class="content-card mt-24">
                    <div class="card-header">
                        <h2 class="card-title"><asp:Label ID="lblTituloAcciones" runat="server" Text="Acciones disponibles" /></h2>
                        <p class="card-subtitle"><asp:Label ID="lblSubtituloAcciones" runat="server" Text="Elegí cómo proceder ante lo detectado (o como chequeo de rutina, aunque no haya inconsistencias)." /></p>
                    </div>

                    <div class="acciones-grid">

                        <a class="accion-tile" href="FormBackupRestore.aspx">
                            <div class="accion-icono">💾</div>
                            <div class="accion-titulo"><asp:Label ID="lblAccionBackupTitulo" runat="server" Text="Realizar backup" /></div>
                            <div class="accion-desc"><asp:Label ID="lblAccionBackupDesc" runat="server" Text="Genera un respaldo del estado actual de la base de datos." /></div>
                        </a>

                        <a class="accion-tile" href="FormBackupRestore.aspx">
                            <div class="accion-icono">♻️</div>
                            <div class="accion-titulo"><asp:Label ID="lblAccionRestoreTitulo" runat="server" Text="Restaurar backup" /></div>
                            <div class="accion-desc"><asp:Label ID="lblAccionRestoreDesc" runat="server" Text="Revierte la base de datos a un respaldo anterior conocido como válido." /></div>
                        </a>

                        <div class="accion-tile accion-tile-peligro">
                            <div class="accion-icono">🔁</div>
                            <div class="accion-titulo"><asp:Label ID="lblAccionRecalcularTitulo" runat="server" Text="Recalcular dígitos verificadores" /></div>
                            <div class="accion-desc"><asp:Label ID="lblAccionRecalcularDesc" runat="server" Text="Asume el estado actual de la base como válido y recalcula todos los DVH/DVV/CR desde cero. Usar solo después de confirmar que los cambios detectados son legítimos." /></div>
                            <asp:Button ID="btnRecalcular" runat="server"
                                Text="Recalcular y aceptar estado actual"
                                CssClass="btn-secondary btn-peligro"
                                OnClick="btnRecalcular_Click"
                                OnClientClick="return confirmarYMostrarCargaRecalculo();" />
                        </div>

                    </div>
                </div>

            </div>
        </div>

    </form>

    <script type="text/javascript">
        function confirmarYMostrarCargaRecalculo() {
            if (!confirm('Esto va a asumir el estado ACTUAL de la base como correcto, incluyendo cualquier inconsistencia detectada. ¿Confirmás que ya investigaste el origen del cambio?')) {
                return false;
            }

            var overlay = document.getElementById('cargaOverlay');
            if (overlay) overlay.style.display = 'flex';
            return true;
        }

        window.addEventListener('DOMContentLoaded', function () {
            var overlay = document.getElementById('cargaOverlay');
            if (overlay) overlay.style.display = 'none';
        });
    </script>
</body>
</html>