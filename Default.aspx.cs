using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Net;
using System.IO;
using System.Text;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack)
        {

        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        //if (e.CommandArgument.ToString() == "Select")
        {

        }
    }
    protected void Button1_Command(object sender, CommandEventArgs e)
    {
      
    }
    protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
    {

    }
    protected void DataList1_DataBinding(object sender, EventArgs e)
    {

    }
    protected void DataList1_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (DataList1.SelectedItem != null)
        {
            Label ISBN = ((Label)DataList1.SelectedItem.FindControl("ISBNLabel"));
            TextBox1.Text = ISBN.Text;

            //string strFormValues = Request.Form.ToString();
            string strNewValue;
            //string strResponse;
            //string Token;
            //Token = "Aqui você digitará o seu Token";

            //// Cria o HttpWebRequest

            string url = "https://www.brpay.com.br/security/webpagamentos/webpagto.aspx";
            url += "?email_cobranca=suporte@lojamodelo.com.br&tipo=CBR&moeda=BRL&item_id=12345&item_descr=" + Server.UrlDecode("Descrição do item à ser vendido") + "&item_quant=1&item_valor=100";

            Response.Redirect(url , false);
            //string url = "http://localhost:1699/LojaMarleide/resp.aspx";
            /*HttpWebRequest req = (HttpWebRequest)WebRequest.Create(url);
            //https://www.brpay.com.br/security/webpagamentos/webpagto
            // Prepara os valores para o envio à BRpay
            req.Method = "POST";
            req.ContentType = "application/x-www-form-urlencoded";
            strNewValue = "email_cobranca=suporte@lojamodelo.com.br&tipo=CBR&moeda=BRL&item_id=12345&item_descr=Descrição do item à ser vendido&item_quant=1&item_valor=100";
            req.ContentLength = strNewValue.Length;

            // Envia para a BRpay a string para validação dos dados

            StreamWriter stOut = new StreamWriter(req.GetRequestStream(), System.Text.Encoding.Default);
            stOut.Write(strNewValue);
            stOut.Close();

            StreamReader stIn = new StreamReader(req.GetResponse().GetResponseStream(), Encoding.UTF8);
            string strResponse = stIn.ReadToEnd();
            stIn.Close();
            Response.Write(strResponse);*/

        }
    }
}
