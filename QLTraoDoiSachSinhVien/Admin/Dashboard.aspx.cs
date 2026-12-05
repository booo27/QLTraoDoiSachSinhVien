
using System;
using System.Data.SqlClient;
using QLTraoDoiSachSinhVien.DataAccess;

namespace QLTraoDoiSachSinhVien.Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboard();
            }
        }

        private void LoadDashboard()
        {
            try
            {
                using (SqlConnection conn = DbConnection.GetConnection())
                {
                    conn.Open();

                    lblTaiKhoan.Text = GetCount(conn, "TaiKhoan").ToString();
                    lblTinDang.Text = GetCount(conn, "TinDangSach").ToString();
                    lblDonHang.Text = GetCount(conn, "DonHang").ToString();

                    lblBaoCao.Text = GetCount(
                        conn,
                        "BaoCaoViPham",
                        "WHERE TrangThai = 'ChoXuLy'"
                    ).ToString();
                }
            }
            catch (Exception ex)
            {
                Response.Write(
                    "<p style='color:red'>Lỗi tải Dashboard: "
                    + Server.HtmlEncode(ex.Message)
                    + "</p>"
                );
            }
        }

        private int GetCount(
            SqlConnection conn,
            string tableName,
            string condition = "")
        {
            string sql = "SELECT COUNT(*) FROM " + tableName + " " + condition;

            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                return Convert.ToInt32(cmd.ExecuteScalar());
            }
        }
    }
}
