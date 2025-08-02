<%@ Page Title="" Language="C#" MasterPageFile="~/mst3/MasterPage.master" AutoEventWireup="true" CodeFile="home.aspx.cs" Inherits="mst3_home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style3
        {
            font-size: large;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    
        <br />
        <table class="style1">
            <tr>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td bgcolor="#00CC99" 
                    style="text-align: center; color: #993366; font-size: x-large">
                    Online Wedding Collection Product</td>
            </tr>
            <tr>
                <td 
                    style="text-align: center; color: #993366; font-size: x-large">
                    &nbsp;</td>
            </tr>
        </table>
    
    <br />
    <center>
        <asp:DataList ID="DataList1" runat="server" DataSourceID="SqlDataSource1" 
            RepeatColumns="3" RepeatDirection="Horizontal" style="text-align: center" 
            BackColor="White" BorderColor="#999999" BorderStyle="None" BorderWidth="1px" 
            CellPadding="3" GridLines="Vertical" Width="866px">
            <AlternatingItemStyle BackColor="#DCDCDC" />
            <FooterStyle BackColor="#CCCCCC" ForeColor="Black" />
            <HeaderStyle BackColor="#000084" Font-Bold="True" ForeColor="White" />
            <ItemStyle BackColor="#EEEEEE" ForeColor="Black" />
            <ItemTemplate>
                <table class="style1" style="height: 303px">
                    <tr>
                        <td style="text-align: center" class="style2">
                            Product ID:<asp:Label ID="Label2" runat="server" Text='<%# Eval("pid") %>'></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td style="text-align: center">
                            <asp:Image ID="Image2" runat="server" ImageUrl='<%# Eval("pimage") %>' 
                                Height="153px" Width="135px" />
                        </td>
                    </tr>
                    <tr>
                        <td class="style2" style="text-align: center">
                            Product Name:<asp:Label ID="Label3" runat="server" Text='<%# Eval("pname") %>'></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td style="text-align: center">
                            Price:<asp:Label ID="Label4" runat="server" Text='<%# Eval("price") %>'></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td style="text-align: center">
                            Quantity:<asp:DropDownList ID="DropDownList1" runat="server">
                                <asp:ListItem>1</asp:ListItem>
                                <asp:ListItem>2</asp:ListItem>
                                <asp:ListItem>3</asp:ListItem>
                                <asp:ListItem>4</asp:ListItem>
                                <asp:ListItem>5</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td style="text-align: center">
                            <asp:ImageButton ID="ImageButton1" runat="server" Height="47px" 
                                ImageUrl="~/image/WhatsApp Image 2024-03-11 at 12.27.19 PM.jpeg" 
                                PostBackUrl="~/mst3/customerlogin.aspx" Width="150px" />
                        </td>
                    </tr>
                </table>
                <br />
            </ItemTemplate>
            <SelectedItemStyle BackColor="#008A8C" Font-Bold="True" ForeColor="White" />
        </asp:DataList>
        </center>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            SelectCommand="SELECT * FROM [product_mst]"></asp:SqlDataSource>
    </p>
    <p>
    </p>
    <p>
    </p>
    <p>
    </p>
    <p>
    </p>
    <p>
    </p>
    <p>
    </p>
</asp:Content>

