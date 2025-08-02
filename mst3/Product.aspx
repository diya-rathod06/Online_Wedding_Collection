<%@ Page Title="" Language="C#" MasterPageFile="~/mst3/ProductMasterPage2.master" AutoEventWireup="true" CodeFile="Product.aspx.cs" Inherits="mst3_Product" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style2
        {
            width: 222px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <p>
        <br />
        <table class="style1">
            <tr>
                <td bgcolor="#00CC99" 
                    style="font-size: x-large; font-weight: 700; color: #993366">
                    Product</td>
            </tr>
            <tr>
                <td>
                    You Have Product in your Cart
                    <asp:Label ID="Label1" runat="server"></asp:Label>
&nbsp;&nbsp;
                    <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/mst3/cart.aspx">Show Cart</asp:HyperLink>
                </td>
            </tr>
        </table>
    </p>
    <p>
    <center>
        <asp:DataList ID="DataList1" runat="server" 
            DataSourceID="SqlDataSource1" RepeatDirection="Horizontal" 
            onitemcommand="DataList1_ItemCommand" RepeatColumns="3" BackColor="White" 
            BorderColor="#DEDFDE" BorderStyle="None" BorderWidth="1px" CellPadding="4" 
            ForeColor="Black" GridLines="Vertical">
            <AlternatingItemStyle BackColor="White" />
            <FooterStyle BackColor="#CCCC99" />
            <HeaderStyle BackColor="#6B696B" Font-Bold="True" ForeColor="White" />
            <ItemStyle BackColor="#F7F7DE" />
            <ItemTemplate>
                <table class="style1">
                    <tr>
                        <td class="style2">
                            Product ID:<asp:Label ID="Label4" runat="server" Text='<%# Eval("pid") %>'></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td class="style2">
                            <asp:Image ID="Image1" runat="server" Height="100px" 
                                ImageUrl='<%# Eval("pimage") %>' Width="100px" />
                        </td>
                    </tr>
                    <tr>
                        <td class="style2">
                            Product Name:<asp:Label ID="Label3" runat="server" Text='<%# Eval("pname") %>'></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td class="style2">
                            Price:<asp:Label ID="Label2" runat="server" Text='<%# Eval("price") %>'></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td class="style2">
                            Quantity:<asp:DropDownList ID="DropDownList1" runat="server">
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td class="style2">
                            &nbsp;<asp:ImageButton ID="ImageButton1" runat="server" 
                                CommandArgument='<%# Eval("pid")%>' CommandName="addtocart" 
                                ImageUrl="~/image/addtocart" PostBackUrl="~/mst3/cart.aspx" Width="129px" />
                        </td>
                    </tr>
                </table>
                <br />
            </ItemTemplate>
            <SelectedItemStyle BackColor="#CE5D5A" Font-Bold="True" ForeColor="White" />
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
    <p>
    </p>
    <p>
    </p>
    <p>
    </p>
    <p>
    </p>
</asp:Content>

