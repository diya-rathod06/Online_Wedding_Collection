<%@ Page Title="" Language="C#" MasterPageFile="~/mst3/ProductMasterPage2.master" AutoEventWireup="true" CodeFile="placeorder.aspx.cs" Inherits="mst3_placeorder" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style2
        {
            width: 137px;
            color: #993366;
        }
        .style3
        {
            width: 399px;
        }
        .style4
        {
            width: 216px;
            color: #993366;
        }
        .style5
        {
            width: 216px;
            height: 134px;
            color: #993366;
        }
        .style6
        {
            height: 134px;
            width: 644px;
        }
        .style7
        {
            width: 644px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <p>
        <br />
        <table class="style1" style="height: 85px; width: 45%">
            <tr>
                <td class="style2">
                    Order ID</td>
                <td class="style3">
                    <asp:Label ID="Label1" runat="server" style="color: #993366">73825212018yle21</asp:Label>
                </td>
            </tr>
            <tr>
                <td class="style2">
                    Order Date</td>
                <td class="style3">
                    <asp:Label ID="Label2" runat="server" style="color: #993366">06-03-2024</asp:Label>
                </td>
            </tr>
        </table>
    </p>
    <table class="style1" style="height: 193px; width: 72%">
        <tr>
            <td class="style5">
                Type Your Address</td>
            <td class="style6">
                <asp:TextBox ID="TextBox2" runat="server" Height="103px" TextMode="MultiLine" 
                    Width="381px" ForeColor="#993366"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="style4">
                Mobile Number</td>
            <td class="style7">
                <asp:TextBox ID="TextBox3" runat="server" Height="32px" Width="374px" 
                    ForeColor="#993366" BackColor="White"></asp:TextBox>
            </td>
        </tr>
    </table>
    <p>
        &nbsp;</p>
    <p>
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="Button6" runat="server" BackColor="#00CC99" 
            BorderColor="#990000" ForeColor="#993366" 
            style="font-weight: 700; font-size: large" Text="Checkout" Width="150px" 
            PostBackUrl="~/mst3/placesuccessfully.aspx" />
        &nbsp;</p>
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

