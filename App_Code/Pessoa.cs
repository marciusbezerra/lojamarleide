using System;
using System.Data;
using System.Configuration;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Collections.Generic;

/// <summary>
/// Summary description for Pessoa
/// </summary>
public class Pessoa
{
    public Pessoa()
    {
    }
    public Pessoa(int id, string nome)
    {
        this.id = id;
        this.nome = nome;
    }
    private int id;
    private string nome;
    public int ID
    {
        get { return id; }
        set { id = value; }
    }
    public string Nome
    {
        get { return nome; }
        set { nome = value; }
    }

    public List<Pessoa> PegarPessoa(int id)
    {
        List<Pessoa> p = new List<Pessoa>();
        p.Add(new Pessoa(1, "MARCIUS CARNEIRO BEZERRA"));
        p.Add(new Pessoa(2, "LIA CARNEIRO BEZERRA GOSTOZA"));
        p.Add(new Pessoa(3, "MARIA MARLEIDE NOBRE MAIA GOSTOZA"));
        return p;
    }

    public void GravarPessoa(int id, string nome)
    {

    }
}
