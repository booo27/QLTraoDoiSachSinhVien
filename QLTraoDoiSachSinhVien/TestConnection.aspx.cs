
using System;
using QLTraoDoiSachSinhVien.DataAccess;

namespace QLTraoDoiSachSinhVien
{
    public partial class TestConnection : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                using (var conn = DbConnection.GetConnection())
                {
                    conn.Open();
                    Response.Write("KET NOI SQL SERVER THANH CONG!");
                }
            }
            catch (Exception ex)
            {
                Response.Write("LOI KET NOI: " + ex.Message);
            }
        }
    }
}
