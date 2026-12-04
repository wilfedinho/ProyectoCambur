<%@ Control Language="C#" AutoEventWireup="true" CodeFile="HeaderUsuario.ascx.cs" Inherits="HeaderUsuario" %>

<div class="header-user">
    <div class="selector-idioma-header">
        <span class="selector-idioma-icono" aria-hidden="true">🌐</span>
        <asp:DropDownList ID="ddlIdiomaHeader" runat="server" CssClass="ddl-idioma-header"
            AutoPostBack="true" OnSelectedIndexChanged="ddlIdiomaHeader_SelectedIndexChanged"
            CausesValidation="false" ToolTip="" />
    </div>
    <div class="user-avatar">
        <asp:Label ID="lblIniciales" runat="server" Text="" />
    </div>
    <div class="user-info">
        <asp:Label ID="lblNombreProfesional" runat="server" CssClass="user-name" Text="" />
        <asp:Label ID="lblRolActual" runat="server" CssClass="user-role" Text="" />
    </div>
</div>
