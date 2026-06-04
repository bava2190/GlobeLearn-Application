<%@ Page Title="Manage Countries" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageCountries.aspx.cs" Inherits="GlobeLearn.ManageCountries" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-row {
            margin-bottom: 14px;
            display: flex;
            align-items: flex-start;
            gap: 10px;
        }
        .form-row label {
            display: inline-block;
            width: 110px;
            font-weight: bold;
            padding-top: 4px;
            font-family: 'Lucida Fax', serif;
        }
        .form-row textarea,
        .form-row input[type="text"] {
            font-family: Arial, sans-serif;
        }
        .flag-preview {
            width: 90px;
            height: 60px;
            object-fit: cover;
            border: 1px solid #ccc;
            border-radius: 4px;
            vertical-align: middle;
            margin-left: 8px;
        }
        .btn-bar {
            margin: 18px 0;
        }
        .btn-bar input[type="submit"],
        .btn-bar input[type="button"] {
            margin-right: 8px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div>
        <span style="font-size: xx-large; font-weight: 700">Manage Countries</span>
    </div>
    <br />

    <%-- Hidden field stores CountryId when a row is selected for Edit/Delete --%>
    <asp:HiddenField ID="hfCountryId" runat="server" Value="0" />

    <div class="form-row">
        <label>Name:</label>
        <asp:TextBox ID="txtName" runat="server" Width="240px"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName"
            ErrorMessage=" * Country name is required." ForeColor="Red" Display="Dynamic"
            ValidationGroup="vgSave"></asp:RequiredFieldValidator>
    </div>

    <div class="form-row">
        <label>Region:</label>
        <asp:TextBox ID="txtRegion" runat="server" Width="240px"></asp:TextBox>
    </div>

    <div class="form-row">
        <label>Language:</label>
        <asp:TextBox ID="txtLanguage" runat="server" Width="240px"></asp:TextBox>
    </div>

    <div class="form-row">
        <label>Currency:</label>
        <asp:TextBox ID="txtCurrency" runat="server" Width="240px"></asp:TextBox>
    </div>

    <div class="form-row">
        <label>Description:</label>
        <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine"
            Rows="4" Width="420px"></asp:TextBox>
    </div>

    <div class="form-row">
        <label>Etiquette:</label>
        <asp:TextBox ID="txtEtiquette" runat="server" TextMode="MultiLine"
            Rows="4" Width="420px"></asp:TextBox>
    </div>

    <div class="form-row">
        <label>Capital:</label>
        <asp:TextBox ID="txtCapital" runat="server" Width="240px"></asp:TextBox>
    </div>

    <div class="form-row">
        <label>Famous<br />Attraction:</label>
        <asp:TextBox ID="txtFamousAttraction" runat="server" Width="420px"></asp:TextBox>
    </div>

    <div class="form-row">
        <label>Greeting<br />Style:</label>
        <asp:TextBox ID="txtGreetingStyle" runat="server" Width="420px"></asp:TextBox>
    </div>

    <div class="form-row">
        <label>Flag Image:</label>
        <div>
            <asp:FileUpload ID="fuFlag" runat="server" />
            <br />
            <small style="color:#888;">JPG / PNG / GIF / WEBP. Leave blank to keep existing image on update.</small>
            <br />
            <asp:Image ID="imgFlagPreview" runat="server" CssClass="flag-preview" Visible="false" AlternateText="Flag preview" />
            <asp:Label ID="lblCurrentImage" runat="server" ForeColor="Gray" Font-Italic="true"></asp:Label>
        </div>
    </div>

    <div class="btn-bar">
        <asp:Button ID="btnAdd" runat="server" Text="ADD" OnClick="btnAdd_Click"
            ValidationGroup="vgSave"
            BackColor="#009900" BorderColor="White" Font-Bold="True" Font-Italic="True"
            Font-Size="Medium" ForeColor="White" Height="52px" Width="125px" />
        &nbsp;
        <asp:Button ID="btnUpdate" runat="server" Text="UPDATE" OnClick="btnUpdate_Click"
            ValidationGroup="vgSave" Enabled="false"
            BackColor="#009900" BorderColor="White" Font-Bold="True" Font-Italic="True"
            Font-Size="Medium" ForeColor="White" Height="52px" Width="125px" />
        &nbsp;
        <asp:Button ID="btnDelete" runat="server" Text="DELETE" OnClick="btnDelete_Click"
            CausesValidation="false" Enabled="false"
            OnClientClick="return confirm('Are you sure you want to delete this country? This may affect related quizzes and forum posts.');"
            BackColor="#cc0000" BorderColor="White" Font-Bold="True" Font-Italic="True"
            Font-Size="Medium" ForeColor="White" Height="52px" Width="125px" />
        &nbsp;
        <asp:Button ID="btnClear" runat="server" Text="CLEAR" OnClick="btnClear_Click"
            CausesValidation="false"
            BackColor="#2c3e50" BorderColor="White" Font-Bold="True" Font-Italic="True"
            Font-Size="Medium" ForeColor="White" Height="52px" Width="125px" />
    </div>

    <asp:Label ID="lblMessage" runat="server" Font-Bold="True"></asp:Label>

    <br /><br />

    <asp:GridView ID="gvCountries" runat="server" AutoGenerateColumns="False" CellPadding="4"
        OnSelectedIndexChanged="gvCountries_SelectedIndexChanged"
        GridLines="None" ForeColor="#333333" Width="100%"
        EmptyDataText="No countries have been added yet.">
        <AlternatingRowStyle BackColor="White" />
        <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
        <RowStyle BackColor="#E3EAEB" />
        <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
        <Columns>
            <asp:CommandField ShowSelectButton="True" SelectText="Select" />
            <asp:BoundField DataField="CountryId" HeaderText="ID" ItemStyle-Width="40px" />
            <asp:BoundField DataField="Name" HeaderText="Country Name" />
            <asp:BoundField DataField="Region" HeaderText="Region" />
            <asp:BoundField DataField="Language" HeaderText="Language" />
            <asp:BoundField DataField="Currency" HeaderText="Currency" />
            <asp:TemplateField HeaderText="Flag">
                <ItemTemplate>
                    <asp:Image runat="server"
                        ImageUrl='<%# string.IsNullOrEmpty(Eval("FlagImageURL").ToString()) ? ResolveUrl("~/Images/UI/no-flag.png") : ResolveUrl(Eval("FlagImageURL").ToString()) %>'
                        Width="70px" Height="45px"
                        style="object-fit:cover; border-radius:3px; border:1px solid #ddd;"
                        AlternateText="flag" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

</asp:Content>