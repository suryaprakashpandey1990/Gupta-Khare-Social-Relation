using System;
using System.Data;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;
using System.Data.SqlClient;
using System.Text;
using System.Net;
using System.IO;

/// <summary>
/// Summary description for Program
/// </summary>
public class Program
{
    SqlCommand com = null;
    SqlConnection con = null;
    SqlDataAdapter da = null;
    SqlDataSource dr = null;
    DataSet ds = null;
    public Program()
    {
        string str = Connection.Connectionstring();
        com = new SqlCommand();
        con = new SqlConnection(str);
        con.Open();
        com.Connection = con;
    }

    public DateTime? RetDate(string val)
    {
        if (val != "")
        {
            return Convert.ToDateTime(val);
        }
        else
            return null;
    }


    public int ReturnInt(string val)
    {
        if (val != "")
        {
            return Convert.ToInt32(val);
        }
        else return 0;
    }
    public Int64 ReturnLong(string val)
    {
        if (val != "")
        {
            return Convert.ToInt64(val);
        }
        else return 0;

    }

    
    public bool trans(string str)
    {
        try
        {
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
            com = new SqlCommand(str, con);
            com.ExecuteNonQuery();
            com.Dispose();
            con.Close();
            return true;
        }
        catch
        { return false; }
    }

    public DataSet checklogin1(string username, string password)
    {
        try
        {
            ds = new DataSet();
            da = new SqlDataAdapter("select * from UserMaster where username='" + username + "' and password='" + password + "' ", con);
            da.SelectCommand.CommandType = CommandType.Text;
            da.Fill(ds);
        }
        catch
        {


        }

        return ds;

    }

    public DataTable Filldata(string str)
    {
        try
        {
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
            ds = new DataSet();
            da = new SqlDataAdapter(str, con);
            da.SelectCommand.CommandType = CommandType.Text;
            da.Fill(ds);
            con.Close();
            return ds.Tables[0];
        }
        catch
        {
            return null;
        }
        finally { con.Close(); }
    }


   
}