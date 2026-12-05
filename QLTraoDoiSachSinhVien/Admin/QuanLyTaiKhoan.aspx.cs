
using System;
using System.Data;
using System.Data.SqlClient;
using QLTraoDoiSachSinhVien.DataAccess;

namespace QLTraoDoiSachSinhVien.Admin
{
    public partial class QuanLyTaiKhoan : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadThongKe();
                LoadTaiKhoan();
            }
        }

        // =========================
        // THỐNG KÊ TÀI KHOẢN
        // =========================
        private void LoadThongKe()
        {
            try
            {
                using (SqlConnection conn = DbConnection.GetConnection())
                {
                    if (conn.State != ConnectionState.Open)
                    {
                        conn.Open();
                    }

                    string sql = @"
                        SELECT
                            COUNT(*) AS TongTaiKhoan,
                            COALESCE(SUM(CASE
                                WHEN VaiTro = 'SinhVien' THEN 1
                                ELSE 0
                            END), 0) AS TongSinhVien,
                            COALESCE(SUM(CASE
                                WHEN TrangThai = 1 THEN 1
                                ELSE 0
                            END), 0) AS DangHoatDong,
                            COALESCE(SUM(CASE
                                WHEN TrangThai = 0 THEN 1
                                ELSE 0
                            END), 0) AS BiKhoa
                        FROM TaiKhoan";

                    using (SqlCommand cmd = new SqlCommand(sql, conn))
                    {
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                lblTongTaiKhoan.Text =
                                    reader["TongTaiKhoan"].ToString();

                                lblTongSinhVien.Text =
                                    reader["TongSinhVien"].ToString();

                                lblDangHoatDong.Text =
                                    reader["DangHoatDong"].ToString();

                                lblBiKhoa.Text =
                                    reader["BiKhoa"].ToString();
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Lỗi tải thống kê: " + ex.Message, false);
            }
        }

        // =========================
        // TẢI DANH SÁCH TÀI KHOẢN
        // =========================
        private void LoadTaiKhoan()
        {
            try
            {
                using (SqlConnection conn = DbConnection.GetConnection())
                {
                    if (conn.State != ConnectionState.Open)
                    {
                        conn.Open();
                    }

                    string sql = @"
                        SELECT
                            TK.MaTaiKhoan,
                            TK.TenDangNhap,
                            TK.Email,
                            TK.VaiTro,
                            TK.TrangThai,
                            TK.NgayTao,
                            HS.HoTen,
                            HS.MaSinhVien,
                            HS.Lop
                        FROM TaiKhoan TK
                        LEFT JOIN HoSoSinhVien HS
                            ON TK.MaTaiKhoan = HS.MaTaiKhoan
                        WHERE
                            (
                                @TuKhoa = ''
                                OR TK.TenDangNhap LIKE @TimKiem
                                OR TK.Email LIKE @TimKiem
                                OR HS.HoTen LIKE @TimKiem
                                OR HS.MaSinhVien LIKE @TimKiem
                            )
                            AND
                            (
                                @TrangThai = -1
                                OR TK.TrangThai = @TrangThai
                            )
                        ORDER BY TK.MaTaiKhoan DESC";

                    using (SqlCommand cmd = new SqlCommand(sql, conn))
                    {
                        string tuKhoa = txtSearch.Text.Trim();

                        cmd.Parameters.Add("@TuKhoa", SqlDbType.NVarChar, 200)
                            .Value = tuKhoa;

                        cmd.Parameters.Add("@TimKiem", SqlDbType.NVarChar, 402)
                            .Value = "%" + tuKhoa + "%";

                        int trangThai = -1;

                        if (ddlTrangThai.SelectedValue != "All")
                        {
                            trangThai = Convert.ToInt32(
                                ddlTrangThai.SelectedValue);
                        }

                        cmd.Parameters.Add("@TrangThai", SqlDbType.Int)
                            .Value = trangThai;

                        DataTable dt = new DataTable();

                        using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                        {
                            adapter.Fill(dt);
                        }

                        gvTaiKhoan.DataSource = dt;
                        gvTaiKhoan.DataBind();
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Lỗi tải danh sách tài khoản: " + ex.Message, false);
            }
        }

        // =========================
        // NÚT TÌM KIẾM
        // =========================
        protected void btnTimKiem_Click(object sender, EventArgs e)
        {
            LoadTaiKhoan();
        }

        // =========================
        // NÚT LÀM MỚI
        // =========================
        protected void btnLamMoi_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlTrangThai.SelectedValue = "All";

            lblThongBao.Visible = false;

            LoadThongKe();
            LoadTaiKhoan();
        }

        // =========================
        // KHÓA / MỞ KHÓA TÀI KHOẢN
        // =========================
        protected void gvTaiKhoan_RowCommand(object sender,
            System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName != "ToggleStatus")
            {
                return;
            }

            try
            {
                int maTaiKhoan = Convert.ToInt32(e.CommandArgument);

                using (SqlConnection conn = DbConnection.GetConnection())
                {
                    if (conn.State != ConnectionState.Open)
                    {
                        conn.Open();
                    }

                    string sql = @"
                        UPDATE TaiKhoan
                        SET TrangThai =
                            CASE
                                WHEN TrangThai = 1 THEN 0
                                ELSE 1
                            END
                        WHERE MaTaiKhoan = @MaTaiKhoan
                          AND VaiTro = 'SinhVien'";

                    using (SqlCommand cmd = new SqlCommand(sql, conn))
                    {
                        cmd.Parameters.Add("@MaTaiKhoan", SqlDbType.Int)
                            .Value = maTaiKhoan;

                        int ketQua = cmd.ExecuteNonQuery();

                        if (ketQua > 0)
                        {
                            ShowMessage(
                                "Đã cập nhật trạng thái tài khoản thành công.",
                                true);
                        }
                        else
                        {
                            ShowMessage(
                                "Không thể thay đổi trạng thái. " +
                                "Tài khoản có thể là Admin hoặc không tồn tại.",
                                false);
                        }
                    }
                }

                LoadThongKe();
                LoadTaiKhoan();
            }
            catch (Exception ex)
            {
                ShowMessage("Lỗi cập nhật tài khoản: " + ex.Message, false);
            }
        }

        // =========================
        // HIỂN THỊ THÔNG BÁO
        // =========================
        private void ShowMessage(string message, bool thanhCong)
        {
            lblThongBao.Text = message;
            lblThongBao.Visible = true;

            if (thanhCong)
            {
                lblThongBao.ForeColor =
                    System.Drawing.Color.Green;
            }
            else
            {
                lblThongBao.ForeColor =
                    System.Drawing.Color.Red;
            }
        }
    }
}
