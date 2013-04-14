<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" Title="Untitled Page" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:XmlDataSource ID="XmlDataSource1" runat="server" DataFile="~/XMLFile.xml"></asp:XmlDataSource>
    <asp:DataList ID="DataList1" runat="server" CellPadding="4" DataSourceID="XmlDataSource1"
        ForeColor="#333333" OnItemCommand="DataList1_ItemCommand" OnDataBinding="DataList1_DataBinding" OnSelectedIndexChanged="DataList1_SelectedIndexChanged">
        <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
        <SelectedItemStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
        <ItemTemplate>
        <% Response.Write("<form target=\"novo\" action=\"https://www.brpay.com.br/security/webpagamentos/webpagto.aspx\" method=\"post\">");        
            Response.Write("<input type=\"hidden\" name=\"email_cobranca\" value=\"suporte@lojamodelo.com.br\">");
            Response.Write("<input type=\"hidden\" name=\"tipo\" value=\"CBR\">");
            Response.Write("<input type=\"hidden\" name=\"moeda\" value=\"BRL\">");
            Response.Write("<input type=\"hidden\" name=\"item_id\" value=\"12345\">");
            Response.Write("<input type=\"hidden\" name=\"item_descr\" value=\"Descrição do item à ser vendido\">");
            Response.Write("<input type=\"hidden\" name=\"item_quant\" value=\"1\">");
            Response.Write("<input type=\"hidden\" name=\"item_valor\" value=\"100\">");
            Response.Write("<input type=\"submit\" value=\"Enviar\">");
            Response.Write("</form>");
        %>
            ISBN:
            <asp:Label ID="ISBNLabel" runat="server" Text='<%# Eval("ISBN") %>'></asp:Label><br />
            title:
            <asp:Label ID="titleLabel" runat="server" Text='<%# Eval("title") %>'></asp:Label><br />
            price:
            <asp:Label ID="priceLabel" runat="server" Text='<%# Eval("price") %>'></asp:Label><br />
            <br />
            <asp:Button ID="Button1" runat="server" CommandArgument="Select" CommandName="Select"
                OnClick="Button1_Click" OnCommand="Button1_Command" Text="Button" />
        </ItemTemplate>
        <AlternatingItemStyle BackColor="White" />
        <ItemStyle BackColor="#EFF3FB" />
        <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
    </asp:DataList>
    <asp:Panel ID="Panel1" runat="server" Height="50px" Width="125px">
    </asp:Panel>
    <br />
    <asp:GridView ID="GridView1" runat="server" CellPadding="4" DataSourceID="ObjectDataSource1" ForeColor="#333333" GridLines="None" AutoGenerateColumns="False">
        <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
        <RowStyle BackColor="#EFF3FB" />
        <EditRowStyle BackColor="#2461BF" />
        <SelectedRowStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
        <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
        <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
        <AlternatingRowStyle BackColor="White" />
        <Columns>
            <asp:CommandField ShowEditButton="True" />
            <asp:BoundField DataField="Nome" HeaderText="Nome" SortExpression="Nome" />
            <asp:BoundField DataField="ID" HeaderText="ID" SortExpression="ID" />
        </Columns>
    </asp:GridView>
    <br />
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" SelectMethod="PegarPessoa" TypeName="Pessoa" UpdateMethod="GravarPessoa">
        <SelectParameters>
            <asp:Parameter Name="id" Type="Int32" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="id" Type="Int32" />
            <asp:Parameter Name="nome" Type="String" />
        </UpdateParameters>
    </asp:ObjectDataSource>
    <br />
    <asp:Literal ID="Literal1" runat="server"></asp:Literal>
    <asp:PlaceHolder ID="PlaceHolder1" runat="server"></asp:PlaceHolder>
    <div style="z-index: 101; left: 280px; width: 100px; position: absolute; top: 146px;
        height: 100px">
    </div>
    <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
</asp:Content>

