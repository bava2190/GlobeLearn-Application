<%@ Page Title="Manage Users" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" Inherits="GlobeLearn.ManageUsers" %>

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
        .form-row input[type="text"],
        .form-row select {
            font-family: Arial, sans-serif;
            padding: 4px;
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
        <span style="font-size: xx-large; font-weight: 700">Manage Users</span>
    </div>
    <br />

    <div class="form-row">
        <label>Email (ID):</label>
        <asp:TextBox ID="txtEmail" runat="server" Width="240px"></asp:TextBox>
    </div>
    
    <div class="form-row">
        <label>Name:</label>
        <asp:TextBox ID="txtName" runat="server" Width="240px"></asp:TextBox>
    </div>


    <div class="form-row">
        <label>Role:</label>
        <asp:DropDownList ID="ddlRole" runat="server" Width="250px" Height="28px">
            <asp:ListItem Value="Member">Member</asp:ListItem>
            <asp:ListItem Value="Admin">Admin</asp:ListItem>
        </asp:DropDownList>
    </div>

    <div class="btn-bar">
        <asp:Button ID="btnAdd" runat="server" Text="ADD" OnClick="btnAdd_Click" 
            BackColor="#009900" BorderColor="White" Font-Bold="True" Font-Italic="True" 
            Font-Size="Medium" ForeColor="White" Height="52px" Width="125px" />
        
        <asp:Button ID="btnUpdate" runat="server" Text="UPDATE" OnClick="btnUpdate_Click" 
            Enabled="false"
            BackColor="#009900" BorderColor="White" Font-Bold="True" Font-Italic="True" 
            Font-Size="Medium" ForeColor="White" Height="52px" Width="125px" />
        
        <asp:Button ID="btnDelete" runat="server" Text="DELETE" OnClick="btnDelete_Click" 
            Enabled="false" OnClientClick="return confirm('Are you sure you want to delete this user?');"
            BackColor="#cc0000" BorderColor="White" Font-Bold="True" Font-Italic="True" 
            Font-Size="Medium" ForeColor="White" Height="52px" Width="125px" />
            
        <asp:Button ID="btnClear" runat="server" Text="CLEAR" OnClick="btnClear_Click" 
            CausesValidation="false"
            BackColor="#2c3e50" BorderColor="White" Font-Bold="True" Font-Italic="True" 
            Font-Size="Medium" ForeColor="White" Height="52px" Width="125px" />
    </div>

    <asp:Label ID="lblMessage" runat="server" Font-Bold="True"></asp:Label>
    
    <br /><br />

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="Email" DataSourceID="SqlDataSource1" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" EmptyDataText="There are no users to display." GridLines="None" ForeColor="#333333" Width="100%">
        <AlternatingRowStyle BackColor="White" />
        <Columns>
            <asp:CommandField ShowSelectButton="True" SelectText="Select" />
            <asp:ImageField DataImageUrlField="AvatarPath" HeaderText="Avatar" ControlStyle-Width="40px" ControlStyle-Height="40px" ControlStyle-CssClass="img-circle" ItemStyle-HorizontalAlign="Center" />
            <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
            <asp:BoundField DataField="Email" HeaderText="Email" ReadOnly="True" SortExpression="Email" />
            <asp:BoundField DataField="Role" HeaderText="Role" SortExpression="Role" />
        </Columns>
        <EditRowStyle BackColor="#7C6F57" />
        <FooterStyle BackColor="#1C5E55" ForeColor="White" Font-Bold="True" />
        <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
        <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
        <RowStyle BackColor="#E3EAEB" />
        <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
        <SortedAscendingCellStyle BackColor="#F8FAFA" />
        <SortedAscendingHeaderStyle BackColor="#246B61" />
        <SortedDescendingCellStyle BackColor="#D4DFE1" />
        <SortedDescendingHeaderStyle BackColor="#15524A" />
    </asp:GridView>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConnectionString="<%$ ConnectionStrings:GlobeLearnDB %>" 
        SelectCommand="SELECT [Email], [Name], [Role], [AvatarPath] FROM [Users]" 
        UpdateCommand="UPDATE [Users] SET [Name] = @Name, [Role] = @Role WHERE [Email] = @Email" 
        DeleteCommand="DELETE FROM [Users] WHERE [Email] = @Email">
        
        <UpdateParameters>
            <asp:ControlParameter Name="Name" ControlID="txtName" PropertyName="Text" Type="String" />
            <asp:ControlParameter Name="Role" ControlID="ddlRole" PropertyName="SelectedValue" Type="String" />
            <asp:ControlParameter Name="Email" ControlID="txtEmail" PropertyName="Text" Type="String" />
        </UpdateParameters>
        
        <DeleteParameters>
            <asp:ControlParameter Name="Email" ControlID="txtEmail" PropertyName="Text" Type="String" />
        </DeleteParameters>
    </asp:SqlDataSource>
</asp:Content>