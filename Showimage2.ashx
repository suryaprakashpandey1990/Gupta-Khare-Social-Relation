<%@ WebHandler Language="C#" Class="Showimage" %>
using System;
using System.Configuration;
using System.Web;
using System.IO;
using System.Data;
using System.Data.SqlClient;
//using System.Data.OleDb;
public class Showimage : IHttpHandler 
{
    public void ProcessRequest (HttpContext context)
    {
        string empno;
        if (context.Request.QueryString["id"] != null)
            
            empno =context.Request.QueryString["id"];
        else
            throw new ArgumentException("No parameter specified");
        context.Response.ContentType = "image/jpeg";
        Stream strm = ShowEmpImage(empno);
        byte[] buffer = new byte[4096];
        int byteSeq = strm.Read(buffer, 0, 4096);
        while (byteSeq > 0)
        {
            context.Response.OutputStream.Write(buffer, 0, byteSeq);
            byteSeq = strm.Read(buffer, 0, 4096);
        }        
    }
    public Stream ShowEmpImage(string empno)
    {
        string conn = ConfigurationManager.ConnectionStrings["S_DBConnectionString"].ConnectionString;
        SqlConnection connection = new SqlConnection(conn);

        string sql = "SELECT SigPhoto FROM MimbershipRegistration WHERE Reg_ID = @id";
        SqlCommand cmd = new SqlCommand(sql, connection);
    
        cmd.CommandType = CommandType.Text;
        cmd.Parameters.AddWithValue("@id", empno);
        connection.Open();
        object img = cmd.ExecuteScalar();
        try
        {
            return new MemoryStream((byte[])img);
        }
        catch
        {
            return null;
        }
        finally
        {
            connection.Close();
        }
    }
    public bool IsReusable {
        get {
            return false;
        }
    }

}