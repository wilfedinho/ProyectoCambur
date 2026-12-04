<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FormGestionIdiomas.aspx.cs" Inherits="FormGestionIdiomas" %>
<%@ Register Src="~/UserControls/HeaderUsuario.ascx" TagPrefix="uc" TagName="HeaderUsuario" %>
<%@ Register Src="~/UserControls/AyudaRapida.ascx" TagPrefix="uc" TagName="AyudaRapida" %>
<%@ Register Src="~/UserControls/SidebarNavegacion.ascx" TagPrefix="uc" TagName="SidebarNavegacion" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Cambur — Gestión de idiomas</title>
    <link href="EstilosPaginas/Shared.css"             rel="stylesheet" type="text/css"/>
    <link href="EstilosPaginas/HeaderUsuario.css"      rel="stylesheet" type="text/css"/>
    <link href="EstilosPaginas/SidebarNavegacion.css"  rel="stylesheet" type="text/css"/>
    <link href="EstilosPaginas/FormGestionIdiomas.css" rel="stylesheet" type="text/css"/>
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
            <uc:SidebarNavegacion ID="ucSidebarNavegacion" runat="server" PaginaActual="idiomas" />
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
                <uc:AyudaRapida ID="ucAyudaRapida" runat="server" ClaveAyuda="gestionar_idiomas" />
                <uc:HeaderUsuario ID="ucHeaderUsuario" runat="server" />
            </header>

            <div class="page-content">

                <asp:Label ID="lblMensaje" runat="server" Visible="false" />

    
                <div class="content-card">
                    <div class="card-header">
                        <h2 class="card-title"><asp:Label ID="lblTituloNuevoIdioma" runat="server" Text="" /></h2>
                        <p class="card-subtitle"><asp:Label ID="lblSubtituloNuevoIdioma" runat="server" Text="" /></p>
                    </div>

                    <div class="grid-3">
                        <div class="field">
                            <asp:Label ID="lblEtiquetaNuevoIdioma" runat="server" AssociatedControlID="ddlNuevoIdioma" Text="" />
                            <asp:DropDownList ID="ddlNuevoIdioma" runat="server" ClientIDMode="Static"
                                onchange="alternarCampoIdiomaPersonalizado();" />
                            <asp:RequiredFieldValidator ID="rfvNuevoIdioma" runat="server"
                                ControlToValidate="ddlNuevoIdioma" InitialValue=""
                                ErrorMessage="."
                                CssClass="field-error" Display="Dynamic" ValidationGroup="vgIdioma" />
                            <asp:Label ID="lblHintNuevoIdioma" runat="server" CssClass="hint-text" Text="" />
                        </div>

                        <div class="field" id="campoIdiomaPersonalizado" style="display:none;">
                            <asp:Label ID="lblEtiquetaNombreIdiomaPersonalizado" runat="server" AssociatedControlID="txtNombreIdiomaPersonalizado" Text="" />
                            <asp:TextBox ID="txtNombreIdiomaPersonalizado" runat="server" ClientIDMode="Static" MaxLength="50" />
                            <asp:Label ID="lblHintIdiomaPersonalizado" runat="server" CssClass="hint-text" Text="" />
                        </div>
                    </div>

                    <div class="form-actions">
                        <asp:Button ID="btnAltaIdioma" runat="server"
                            Text=""
                            CssClass="btn-primary"
                            ValidationGroup="vgIdioma"
                            OnClick="btnAltaIdioma_Click"
                            OnClientClick="return confirmarYMostrarOverlay();" />
                    </div>
                </div>

                <div id="overlayGenerandoIdioma" class="overlay-carga" style="display:none;">
                    <div class="overlay-carga-card">
                        <div class="overlay-spinner"></div>
                        <p class="overlay-carga-titulo"><asp:Label ID="lblOverlayTitulo" runat="server" Text="" /></p>
                        <p class="overlay-carga-sub"><asp:Label ID="lblOverlaySub" runat="server" Text="" /></p>
                    </div>
                </div>

             
                <div class="content-card mt-24">
                    <div class="card-header">
                        <h2 class="card-title"><asp:Label ID="lblTituloIdiomasSistema" runat="server" Text="" /></h2>
                    </div>

                    <div class="table-wrap">
                        <asp:GridView ID="gvIdiomas" runat="server"
                            CssClass="data-table"
                            AutoGenerateColumns="false"
                            GridLines="None"
                            OnRowCommand="gvIdiomas_RowCommand"
                            OnRowDataBound="gvIdiomas_RowDataBound">

                            <EmptyDataRowStyle CssClass="empty-row" />
                            <HeaderStyle      CssClass="table-header" />
                            <RowStyle         CssClass="table-row" />
                            <AlternatingRowStyle CssClass="table-row table-row-alt" />

                            <Columns>
                                <asp:BoundField DataField="NombreIdioma" HeaderText="Idioma"     HeaderStyle-CssClass="th-left" />
                                <asp:BoundField DataField="CodigoIso"    HeaderText="Código ISO" HeaderStyle-CssClass="th-centro" ItemStyle-CssClass="td-centro" />

                                <asp:TemplateField HeaderText="Estado" HeaderStyle-CssClass="th-centro" ItemStyle-CssClass="td-centro">
                                    <ItemTemplate>
                                        <asp:Label ID="lblEstadoIdioma" runat="server" CssClass="badge-estado" Text="" />
                                        <asp:Label ID="lblEnUso" runat="server" CssClass="badge-estado bloqueado" Text="" Visible="false" />
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Acciones" HeaderStyle-CssClass="th-centro" ItemStyle-CssClass="td-acciones">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lbDesactivar" runat="server"
                                            CommandName="Desactivar"
                                            CommandArgument='<%# Eval("NombreIdioma") %>'
                                            CssClass='<%# (bool)Eval("IsDisponible") ? "tbl-btn tbl-btn-baja" : "tbl-btn-hidden" %>'
                                            OnClientClick="return confirm('¿Confirmás desactivar este idioma? Solo se puede si ningún profesional activo lo está usando.');" />

                                        <asp:LinkButton ID="lbActivar" runat="server"
                                            CommandName="Activar"
                                            CommandArgument='<%# Eval("NombreIdioma") %>'
                                            CssClass='<%# (bool)Eval("IsDisponible") ? "tbl-btn-hidden" : "tbl-btn tbl-btn-reactivar" %>' />

                                        <asp:LinkButton ID="lbVerPendientes" runat="server"
                                            CommandName="VerPendientes"
                                            CommandArgument='<%# Eval("NombreIdioma") %>'
                                            CssClass="tbl-btn tbl-btn-mod" />
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>

                <asp:Panel ID="pnlTraducciones" runat="server" CssClass="content-card mt-24" Visible="false">
                    <div class="card-header">
                        <h2 class="card-title"><asp:Label ID="lblTituloTraducciones" runat="server" Text="" /> — <asp:Label ID="lblIdiomaSeleccionado" runat="server" Text="" /></h2>
                        <p class="card-subtitle"><asp:Label ID="lblSubtituloTraducciones" runat="server" Text="" /></p>
                    </div>

                    <div class="table-wrap">
                        <asp:GridView ID="gvTraducciones" runat="server"
                            CssClass="data-table"
                            AutoGenerateColumns="false"
                            GridLines="None"
                            AllowPaging="True"
                            PageSize="50"
                            OnRowCommand="gvTraducciones_RowCommand"
                            OnRowDataBound="gvTraducciones_RowDataBound"
                            OnPageIndexChanging="gvTraducciones_PageIndexChanging">

                            <PagerStyle CssClass="table-pager" />
                            <PagerSettings Mode="NumericFirstLast" PageButtonCount="10" />


                            <EmptyDataRowStyle CssClass="empty-row" />
                            <HeaderStyle      CssClass="table-header" />
                            <RowStyle         CssClass="table-row" />
                            <AlternatingRowStyle CssClass="table-row table-row-alt" />

                            <Columns>
                                <asp:BoundField DataField="Clave" HeaderText="Clave" HeaderStyle-CssClass="th-left" />

                                <asp:TemplateField HeaderText="Texto" HeaderStyle-CssClass="th-left">
                                    <ItemTemplate>
                                        <asp:TextBox ID="txtTexto" runat="server" Text='<%# Eval("Texto") %>' CssClass="txt-inline" />
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Estado" HeaderStyle-CssClass="th-centro" ItemStyle-CssClass="td-centro">
                                    <ItemTemplate>
                                        <asp:Label ID="lblEstadoTraduccion" runat="server" CssClass="badge-estado" Text="" />
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="" HeaderStyle-CssClass="th-centro" ItemStyle-CssClass="td-acciones">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lbGuardarTraduccion" runat="server"
                                            CommandName="GuardarTraduccion"
                                            CommandArgument='<%# Eval("IdTraduccion") %>'
                                            CssClass="tbl-btn tbl-btn-mod" />
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </asp:Panel>

            </div>
        </div>

    </form>

    <script type="text/javascript">
        var VALOR_IDIOMA_PERSONALIZADO = "__personalizado__";
        var CONFIRM_ALTA_IDIOMA_TEXTO = "<%= Traducir("confirm_alta_idioma").Replace("\"", "\\\"") %>";
        var CONFIRM_ALTA_IDIOMA_PERSONALIZADO_TEXTO = "<%= Traducir("confirm_alta_idioma_personalizado").Replace("\"", "\\\"") %>";
        var ERROR_NOMBRE_IDIOMA_PERSONALIZADO_OBLIGATORIO = "<%= Traducir("error_idioma_personalizado_obligatorio").Replace("\"", "\\\"") %>";

        function alternarCampoIdiomaPersonalizado() {
            var ddl = document.getElementById('ddlNuevoIdioma');
            var campo = document.getElementById('campoIdiomaPersonalizado');
            if (!ddl || !campo) return;
            campo.style.display = (ddl.value === VALOR_IDIOMA_PERSONALIZADO) ? 'block' : 'none';
        }

        function confirmarYMostrarOverlay() {
            if (typeof (Page_ClientValidate) === 'function') {
                if (!Page_ClientValidate('vgIdioma')) {
                    return false;
                }
            }

            var ddl = document.getElementById('ddlNuevoIdioma');
            var esPersonalizado = ddl && ddl.value === VALOR_IDIOMA_PERSONALIZADO;

            if (esPersonalizado) {
                var txt = document.getElementById('txtNombreIdiomaPersonalizado');
                if (!txt || txt.value.trim() === '') {
                    alert(ERROR_NOMBRE_IDIOMA_PERSONALIZADO_OBLIGATORIO);
                    return false;
                }
            }

            var textoConfirmacion = esPersonalizado ? CONFIRM_ALTA_IDIOMA_PERSONALIZADO_TEXTO : CONFIRM_ALTA_IDIOMA_TEXTO;
            if (!confirm(textoConfirmacion)) {
                return false;
            }

            document.getElementById('overlayGenerandoIdioma').style.display = 'flex';
            return true;
        }

        document.addEventListener('DOMContentLoaded', alternarCampoIdiomaPersonalizado);
    </script>
</body>
</html>