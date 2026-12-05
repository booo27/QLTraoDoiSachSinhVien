
using System;
using System.Data;
using System.Data.SqlClient;
using QLTraoDoiSachSinhVien.DataAccess;

namespace QLTraoDoiSachSinhVien.Admin
{
    public partial class QuanLyDanhMuc : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadThongKe();
                LoadDanhMuc();
            }
        }

        // =========================
        // THỐNG KÊ DANH MỤC
        // =========================
        private void LoadThongKe()
        {
            try
            {
                using (SqlConnection conn = DbConnection.GetConnection())
                {
                    if (conn.State != ConnectionState.Open)
                        conn.Open();

                    string sql = @"
                        SELECT
                            COUNT(*) AS TongDanhMuc,
                            COALESCE(SUM(CASE
                                WHEN TrangThai = 1 THEN 1
                                ELSE 0
                            END), 0) AS DangHoatDong,
                            COALESCE(SUM(CASE
                                WHEN TrangThai = 0 THEN 1
                                ELSE 0
                            END), 0) AS NgungHoatDong
                        FROM DanhMucSach";

                    using (SqlCommand cmd = new SqlCommand(sql, conn))
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblTongDanhMuc.Text =
                                reader["TongDanhMuc"].ToString();

                            lblDangHoatDong.Text =
                                reader["DangHoatDong"].ToString();

                            lblNgungHoatDong.Text =
                                reader["NgungHoatDong"].ToString();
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
        // TẢI DANH SÁCH DANH MỤC
        // =========================
        private void LoadDanhMuc()
        {
            try
            {
                using (SqlConnection conn = DbConnection.GetConnection())
                {
                    if (conn.State != ConnectionState.Open)
                        conn.Open();

                    string sql = @"
                        SELECT
                            MaDanhMuc,
                            TenDanhMuc,
                            MoTa,
                            TrangThai
                        FROM DanhMucSach
                        ORDER BY MaDanhMuc DESC";

                    using (SqlCommand cmd = new SqlCommand(sql, conn))
                    {
                        DataTable dt = new DataTable();

                        using (SqlDataAdapter adapter =
                            new SqlDataAdapter(cmd))
                        {
                            adapter.Fill(dt);
                        }

                        gvDanhMuc.DataSource = dt;
                        gvDanhMuc.DataBind();
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Lỗi tải danh mục: " + ex.Message, false);
            }
        }

        // =========================
        // THÊM DANH MỤC
        // =========================
        protected void btnThem_Click(object sender, EventArgs e)
        {
            string tenDanhMuc = txtTenDanhMuc.Text.Trim();
            string moTa = txtMoTa.Text.Trim();

            if (tenDanhMuc == "")
            {
                ShowMessage("Vui lòng nhập tên danh mục.", false);
                return;
            }

            try
            {
                using (SqlConnection conn = DbConnection.GetConnection())
                {
                    if (conn.State != ConnectionState.Open)
                        conn.Open();

                    // Kiểm tra tên danh mục đã tồn tại
                    string sqlKiemTra = @"
                        SELECT COUNT(*)
                        FROM DanhMucSach
                        WHERE TenDanhMuc = @TenDanhMuc";

                    using (SqlCommand cmdCheck =
                        new SqlCommand(sqlKiemTra, conn))
                    {
                        cmdCheck.Parameters.Add("@TenDanhMuc",
                            SqlDbType.NVarChar, 100).Value = tenDanhMuc;

                        int tonTai = Convert.ToInt32(
                            cmdCheck.ExecuteScalar());

                        if (tonTai > 0)
                        {
                            ShowMessage(
                                "Tên danh mục này đã tồn tại.",
                                false);
                            return;
                        }
                    }

                    string sql = @"
                        INSERT INTO DanhMucSach
                            (TenDanhMuc, MoTa, TrangThai)
                        VALUES
                            (@TenDanhMuc, @MoTa, 1)";

                    using (SqlCommand cmd = new SqlCommand(sql, conn))
                    {
                        cmd.Parameters.Add("@TenDanhMuc",
                            SqlDbType.NVarChar, 100).Value = tenDanhMuc;

                        cmd.Parameters.Add("@MoTa",
                            SqlDbType.NVarChar, 255).Value =
                            string.IsNullOrWhiteSpace(moTa)
                                ? (object)DBNull.Value
                                : moTa;

                        cmd.ExecuteNonQuery();
                    }
                }

                LamMoiForm();

                ShowMessage("Thêm danh mục thành công.", true);

                LoadThongKe();
                LoadDanhMuc();
            }
            catch (Exception ex)
            {
                ShowMessage("Lỗi thêm danh mục: " + ex.Message, false);
            }
        }

        // =========================
        // SỬA / ĐỔI TRẠNG THÁI
        // =========================
        protected void gvDanhMuc_RowCommand(object sender,
            System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "SuaDanhMuc")
            {
                try
                {
                    int maDanhMuc = Convert.ToInt32(e.CommandArgument);

                    using (SqlConnection conn = DbConnection.GetConnection())
                    {
                        if (conn.State != ConnectionState.Open)
                            conn.Open();

                        string sql = @"
                            SELECT MaDanhMuc, TenDanhMuc, MoTa
                            FROM DanhMucSach
                            WHERE MaDanhMuc = @MaDanhMuc";

                        using (SqlCommand cmd = new SqlCommand(sql, conn))
                        {
                            cmd.Parameters.Add("@MaDanhMuc",
                                SqlDbType.Int).Value = maDanhMuc;

                            using (SqlDataReader reader = cmd.ExecuteReader())
                            {
                                if (reader.Read())
                                {
                                    hfMaDanhMuc.Value =
                                        reader["MaDanhMuc"].ToString();

                                    txtTenDanhMuc.Text =
                                        reader["TenDanhMuc"].ToString();

                                    txtMoTa.Text =
                                        reader["MoTa"] == DBNull.Value
                                            ? ""
                                            : reader["MoTa"].ToString();

                                    lblTieuDeForm.Text =
                                        "Chỉnh sửa danh mục";

                                    btnThem.Visible = false;
                                    btnCapNhat.Visible = true;
                                    btnHuy.Visible = true;
                                }
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    ShowMessage("Lỗi tải thông tin danh mục: " +
                        ex.Message, false);
                }
            }
            else if (e.CommandName == "ToggleStatus")
            {
                CapNhatTrangThai(e.CommandArgument);
            }
        }

        // =========================
        // CẬP NHẬT DANH MỤC
        // =========================
        protected void btnCapNhat_Click(object sender, EventArgs e)
        {
            string tenDanhMuc = txtTenDanhMuc.Text.Trim();
            string moTa = txtMoTa.Text.Trim();

            if (tenDanhMuc == "")
            {
                ShowMessage("Vui lòng nhập tên danh mục.", false);
                return;
            }

            int maDanhMuc;

            if (!int.TryParse(hfMaDanhMuc.Value, out maDanhMuc))
            {
                ShowMessage("Mã danh mục không hợp lệ.", false);
                return;
            }

            try
            {
                using (SqlConnection conn = DbConnection.GetConnection())
                {
                    if (conn.State != ConnectionState.Open)
                        conn.Open();

                    string sqlCheck = @"
                        SELECT COUNT(*)
                        FROM DanhMucSach
                        WHERE TenDanhMuc = @TenDanhMuc
                          AND MaDanhMuc <> @MaDanhMuc";

                    using (SqlCommand cmdCheck =
                        new SqlCommand(sqlCheck, conn))
                    {
                        cmdCheck.Parameters.Add("@TenDanhMuc",
                            SqlDbType.NVarChar, 100).Value = tenDanhMuc;

                        cmdCheck.Parameters.Add("@MaDanhMuc",
                            SqlDbType.Int).Value = maDanhMuc;

                        if (Convert.ToInt32(cmdCheck.ExecuteScalar()) > 0)
                        {
                            ShowMessage(
                                "Tên danh mục này đã được sử dụng.",
                                false);
                            return;
                        }
                    }

                    string sql = @"
                        UPDATE DanhMucSach
                        SET TenDanhMuc = @TenDanhMuc,
                            MoTa = @MoTa
                        WHERE MaDanhMuc = @MaDanhMuc";

                    using (SqlCommand cmd = new SqlCommand(sql, conn))
                    {
                        cmd.Parameters.Add("@TenDanhMuc",
                            SqlDbType.NVarChar, 100).Value = tenDanhMuc;

                        cmd.Parameters.Add("@MoTa",
                            SqlDbType.NVarChar, 255).Value =
                            string.IsNullOrWhiteSpace(moTa)
                                ? (object)DBNull.Value
                                : moTa;

                        cmd.Parameters.Add("@MaDanhMuc",
                            SqlDbType.Int).Value = maDanhMuc;

                        cmd.ExecuteNonQuery();
                    }
                }

                LamMoiForm();

                ShowMessage("Cập nhật danh mục thành công.", true);

                LoadThongKe();
                LoadDanhMuc();
            }
            catch (Exception ex)
            {
                ShowMessage("Lỗi cập nhật danh mục: " + ex.Message, false);
            }
        }

        // =========================
        // KHÓA / MỞ DANH MỤC
        // =========================
        private void CapNhatTrangThai(object argument)
        {
            try
            {
                int maDanhMuc = Convert.ToInt32(argument);

                using (SqlConnection conn = DbConnection.GetConnection())
                {
                    if (conn.State != ConnectionState.Open)
                        conn.Open();

                    string sql = @"
                        UPDATE DanhMucSach
                        SET TrangThai =
                            CASE
                                WHEN TrangThai = 1 THEN 0
                                ELSE 1
                            END
                        WHERE MaDanhMuc = @MaDanhMuc";

                    using (SqlCommand cmd = new SqlCommand(sql, conn))
                    {
                        cmd.Parameters.Add("@MaDanhMuc",
                            SqlDbType.Int).Value = maDanhMuc;

                        int ketQua = cmd.ExecuteNonQuery();

                        if (ketQua > 0)
                        {
                            ShowMessage(
                                "Đã cập nhật trạng thái danh mục.",
                                true);
                        }
                        else
                        {
                            ShowMessage(
                                "Không tìm thấy danh mục cần cập nhật.",
                                false);
                        }
                    }
                }

                LoadThongKe();
                LoadDanhMuc();
            }
            catch (Exception ex)
            {
                ShowMessage("Lỗi cập nhật trạng thái: " + ex.Message, false);
            }
        }

        // =========================
        // LÀM MỚI BIỂU MẪU
        // =========================
        protected void btnXoaForm_Click(object sender, EventArgs e)
        {
            LamMoiForm();
            LoadDanhMuc();
            LoadThongKe();
        }

        // =========================
        // HỦY CHỈNH SỬA
        // =========================
        protected void btnHuy_Click(object sender, EventArgs e)
        {
            LamMoiForm();
            LoadDanhMuc();
        }

        // =========================
        // RESET FORM
        // =========================
        private void LamMoiForm()
        {
            hfMaDanhMuc.Value = "0";
            txtTenDanhMuc.Text = "";
            txtMoTa.Text = "";

            lblTieuDeForm.Text = "Thêm danh mục mới";

            btnThem.Visible = true;
            btnCapNhat.Visible = false;
            btnHuy.Visible = false;
        }

        // =========================
        // THÔNG BÁO
        // =========================
        private void ShowMessage(string message, bool thanhCong)
        {
            lblThongBao.Text = Server.HtmlEncode(message);
            lblThongBao.Visible = true;

            if (thanhCong)
            {
                lblThongBao.ForeColor =
                    System.Drawing.Color.Green;
                lblThongBao.BackColor =
                    System.Drawing.ColorTranslator.FromHtml("#dcfce7");
            }
            else
            {
                lblThongBao.ForeColor =
                    System.Drawing.Color.Red;
                lblThongBao.BackColor =
                    System.Drawing.ColorTranslator.FromHtml("#fee2e2");
            }
        }
        protected void btnLamMoi_Click(object sender, EventArgs e)
        {
            txtTimDanhMuc.Text = "";
            ddlLocTrangThai.SelectedValue = "All";

            LoadThongKe();
            LoadDanhMuc();
        }
    }
}
