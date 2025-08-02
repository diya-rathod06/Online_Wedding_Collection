<%@ Page Title="" Language="C#" MasterPageFile="~/mst2/MasterPage.master" AutoEventWireup="true" CodeFile="addproduct.aspx.cs" Inherits="mst2_addproduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style6
        {
            color: #FFFFFF;
            height: 31px;
        font-weight: 700;
            text-align: left;
        }
    .style7
    {
        height: 26px;
    }
    .style9
    {
        height: 52px;
    }
    .style10
    {
        height: 26px;
        color: #990000;
    }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table class="tbl">
        <tr>
            <td align="left"  class="style6" colspan="2" bgcolor="#FF6666" >
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<br />
                ADD PRODUCT</td>
        </tr>
        <tr>
            <td align="right" style="color: #990000">
                Product ID:</td>
            <td align="left">
                <asp:TextBox ID="TextBox6" runat="server" BorderColor="#990000" 
                    ForeColor="#990000"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td align="right" style="color: #990000">
                Product Name:</td>
            <td align="left">
                <asp:TextBox ID="TextBox1" runat="server" BorderColor="#990000" 
                    ForeColor="#990000"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td align="right" style="color: #990000">
                Price:</td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server" BorderColor="#990000" 
                    ForeColor="#990000"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td align="right" class="style10">
                Quantity:</td>
            <td class="style7">
                <asp:TextBox ID="TextBox5" runat="server" BorderColor="#990000" 
                    ForeColor="#990000"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td align="right" style="color: #990000">
                Product Image:</td>
            <td>
                <asp:FileUpload ID="FileUpload1" runat="server" BorderColor="#990000" 
                    ForeColor="#990000" />
            </td>
        </tr>
        <tr>
            <td colspan="2" class="style9">
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="Button15" runat="server" onclick="Button15_Click" Text="ADD" 
                    Width="100px" BackColor="#FF6666" ForeColor="White" 
                    style="font-weight: 700" BorderColor="#990000" />
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="Button16" runat="server" BackColor="#FF6666" ForeColor="White" 
                    style="font-weight: 700" Text="Delete" Width="100px" 
                    onclick="Button16_Click" BorderColor="#990000" />
                <br />
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;
                <asp:Label ID="Label1" runat="server" Text="Label" style="color: #990000"></asp:Label>
            </td>
        </tr>
        <tr>
            <td>
                &nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td align="center" colspan="2">
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                &nbsp;</td>
        </tr>
        <tr>
            <td>
                &nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
    </table>
</asp:Content>

