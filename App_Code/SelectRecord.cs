using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Data.OleDb;
using System.Configuration;

/// <summary>
/// Summary description for SelectRecord
/// </summary>
public class SelectRecord
{
    OleDbConnection con = null;
    OleDbCommand cmd = null;
    OleDbDataReader dr = null;
    OleDbDataAdapter da = null;
    DataSet Ds;
    
	public SelectRecord()
	{
        string constr = GetConnection.Getconnectionstring();
        con = new OleDbConnection(constr);
        con.Open();
        cmd = new OleDbCommand();
        cmd.Connection = con;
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
    public Int64 RetLong(string val)
    {
        if (val != "")
        {
            return Convert.ToInt64(val);
        }
        else
            return 0;
    }
    public int RetInt(string val)
    {
        if (val != "")
        {
            return Convert.ToInt32(val);
        }
        else
            return 0;
    }    
    public DataSet Allrecordanytable(long whereid,string tabname,string fieldname)
    {
        try
        {
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
            Ds = new DataSet();
            da = new OleDbDataAdapter("SELECT * FROM "+tabname+" where "+fieldname+"=" + whereid, con);
            da.SelectCommand.CommandType = CommandType.Text;
            da.Fill(Ds);
            con.Close();
            return Ds;
        }
        catch
        {
            return null;
        }
        finally { con.Close(); }
    }
    public DataTable Checklogin( string userid, string pwd)
    {
        try
        {
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
            Ds = new DataSet();
            da = new OleDbDataAdapter("SELECT * FROM UserMaster where User_ID='" + userid+"' and Password='" + pwd + "' ", con);
            da.SelectCommand.CommandType = CommandType.Text;
            da.Fill(Ds);
            con.Close();
            return Ds.Tables[0];
        }
        catch
        {
            return null;
        }
        finally { con.Close(); }
    }
    public DataTable Filldata(string str)
    {
        try
        {
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
            Ds = new DataSet();
            da = new OleDbDataAdapter(str, con);
            da.SelectCommand.CommandType = CommandType.Text;
            da.Fill(Ds);
            con.Close();
            return Ds.Tables[0] ;
        }
        catch
        {
            return null;
        }
        finally { con.Close(); }
    }
    public string Transaction(string str)
    {
        try
        {
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
           cmd = new OleDbCommand(str, con);
           cmd.ExecuteNonQuery();
           con.Close();
           return "";
        }
        catch(Exception ex)
        {
            return ex.Message.ToString();
        }
        finally { con.Close(); }
    }
  }
