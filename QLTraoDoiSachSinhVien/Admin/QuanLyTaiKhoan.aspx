
<%@ Page Title="Quản lý tài khoản"
    Language="C#"
    MasterPageFile="Admin.master"
    AutoEventWireup="true"
    CodeBehind="QuanLyTaiKhoan.aspx.cs"
    Inherits="QLTraoDoiSachSinhVien.Admin.QuanLyTaiKhoan" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        .account-page {
            width: 100%;
            max-width: 100%;
            box-sizing: border-box;
            padding: 10px 0 30px;
            color: #1e293b;
        }

        .account-page * {
            box-sizing: border-box;
        }

        .account-header {
            margin-bottom: 25px;
        }

        .account-header h2 {
            margin: 0 0 8px;
            font-size: 28px;
            font-weight: 700;
            color: #1e293b;
        }

        .account-header p {
            margin: 0;
            font-size: 14px;
            color: #64748b;
        }

        .account-stats {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 18px;
            margin-bottom: 25px;
        }

        .account-stat {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 22px;
            box-shadow: 0 2px 8px rgba(15, 23, 42, 0.04);
        }

        .account-stat-title {
            font-size: 14px;
            color: #64748b;
            margin-bottom: 12px;
        }

        .account-stat-number {
            font-size: 30px;
            font-weight: 700;
            color: #1e293b;
            margin: 0;
        }

        .account-card {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 2px 8px rgba(15, 23, 42, 0.04);
            width: 100%;
        }

        .account-card-header {
            margin-bottom: 22px;
        }

        .account-card-header h3 {
            margin: 0 0 7px;
            font-size: 20px;
            font-weight: 700;
            color: #1e293b;
        }

        .account-card-header p {
            margin: 0;
            font-size: 14px;
            color: #64748b;
        }

        .account-filter {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            align-items: center;
            margin-bottom: 20px;
        }

        .account-input {
            flex: 1 1 300px;
            min-width: 180px;
            height: 42px;
            padding: 0 14px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            background: #fff;
            color: #1e293b;
            font-size: 14px;
            outline: none;
        }

        .account-input:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.10);
        }

        .account-select {
            flex: 0 1 200px;
            min-width: 160px;
            height: 42px;
            padding: 0 12px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            background: #fff;
            font-size: 14px;
            color: #1e293b;
        }

        .account-btn {
            height: 42px;
            padding: 0 20px;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.2s;
            white-space: nowrap;
        }

        .account-btn-search {
            background: #2563eb;
            color: #fff;
        }

        .account-btn-search:hover {
            background: #1d4ed8;
        }

        .account-btn-reset {
            background: #f1f5f9;
            color: #334155;
            border: 1px solid #cbd5e1;
        }

        .account-btn-reset:hover {
            background: #e2e8f0;
        }

        .account-message {
            display: block;
            margin-bottom: 16px;
            padding: 12px 15px;
            border-radius: 8px;
            font-size: 14px;
        }

        .account-table-wrap {
            width: 100%;
            overflow-x: auto;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
        }

        .account-table {
            width: 100%;
            min-width: 1100px;
            border-collapse: collapse;
            background: #fff;
            font-size: 13px;
        }

        .account-table th {
            background: #f8fafc;
            color: #475569;
            font-weight: 700;
            text-align: left;
            padding: 15px 12px;
            border-bottom: 1px solid #e2e8f0;
            white-space: nowrap;
        }

        .account-table td {
            padding: 14px 12px;
            border-bottom: 1px solid #f1f5f9;
            color: #334155;
            vertical-align: middle;
        }

        .account-table tr:hover td {
            background: #f8fafc;
        }

        .account-table tr:last-child td {
            border-bottom: none;
        }

        .account-status-active {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 20px;
            background: #dcfce7;
            color: #166534;
            font-size: 12px;
            font-weight: 600;
            white-space: nowrap;
        }

        .account-status-locked {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 20px;
            background: #fee2e2;
            color: #991b1b;
            font-size: 12px;
            font-weight: 600;
            white-space: nowrap;
        }

        .account-action {
            display: inline-block;
            padding: 7px 12px;
            background: #eff6ff;
            color: #1d4ed8;
            border-radius: 6px;
            font-weight: 600;
            text-decoration: none;
            white-space: nowrap;
        }

        .account-action:hover {
            background: #dbeafe;
            text-decoration: none;
        }

        @media (max-width: 1100px) {
            .account-stats {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 600px) {
            .account-stats {
                grid-template-columns: 1fr;
            }

            .account-card {
                padding: 16px;
            }

            .account-header h2 {
                font-size: 23px;
            }

            .account-filter {
                flex-direction: column;
                align-items: stretch;
            }

            .account-input,
            .account-select,
            .account-btn {
                width: 100%;
                flex: 1 1 auto;
            }
        }
    </style>

    <div class="account-page">

        <div class="account-header">
            <h2>Quản lý tài khoản</h2>
            <p>Quản lý thông tin và trạng thái tài khoản người dùng trong hệ thống.</p>
        </div>

        <!-- Thống kê -->
        <div class="account-stats">

            <div class="account-stat">
                <div class="account-stat-title">Tổng tài khoản</div>
                <h3 class="account-stat-number">
                    <asp:Label ID="lblTongTaiKhoan" runat="server" Text="0" />
                </h3>
            </div>

            <div class="account-stat">
                <div class="account-stat-title">Sinh viên</div>
                <h3 class="account-stat-number">
                    <asp:Label ID="lblTongSinhVien" runat="server" Text="0" />
                </h3>
            </div>

            <div class="account-stat">
                <div class="account-stat-title">Đang hoạt động</div>
                <h3 class="account-stat-number">
                    <asp:Label ID="lblDangHoatDong" runat="server" Text="0" />
                </h3>
            </div>

            <div class="account-stat">
                <div class="account-stat-title">Tài khoản bị khóa</div>
                <h3 class="account-stat-number">
                    <asp:Label ID="lblBiKhoa" runat="server" Text="0" />
                </h3>
            </div>

        </div>

        <!-- Danh sách tài khoản -->
        <div class="account-card">

            <div class="account-card-header">
                <h3>Danh sách tài khoản</h3>
                <p>Tìm kiếm, theo dõi và quản lý trạng thái tài khoản.</p>
            </div>

            <!-- Bộ lọc -->
            <div class="account-filter">

                <asp:TextBox ID="txtSearch" runat="server"
                    CssClass="account-input"
                    placeholder="Nhập tên, email hoặc mã sinh viên để tìm..."
                    onkeyup="locTaiKhoan();" />

                <asp:DropDownList ID="ddlTrangThai" runat="server"
                    CssClass="account-select"
                    onchange="locTaiKhoan();">
                    <asp:ListItem Text="Tất cả trạng thái" Value="All" />
                    <asp:ListItem Text="Đang hoạt động" Value="1" />
                    <asp:ListItem Text="Đã khóa" Value="0" />
                </asp:DropDownList>

                <asp:Button ID="btnTimKiem" runat="server"
                    Text="Tìm kiếm"
                    CssClass="account-btn account-btn-search"
                    OnClick="btnTimKiem_Click" />

                <asp:Button ID="btnLamMoi" runat="server"
                    Text="Làm mới"
                    CssClass="account-btn account-btn-reset"
                    OnClick="btnLamMoi_Click"
                    CausesValidation="false" />

            </div>

            <asp:Label ID="lblThongBao" runat="server"
                Visible="false"
                CssClass="account-message" />

            <!-- Bảng tài khoản -->
            <div class="account-table-wrap">

                <asp:GridView ID="gvTaiKhoan" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="MaTaiKhoan"
                    CssClass="account-table"
                    GridLines="None"
                    EmptyDataText="Không tìm thấy tài khoản nào."
                    OnRowCommand="gvTaiKhoan_RowCommand">

                    <Columns>

                        <asp:BoundField DataField="MaTaiKhoan"
                            HeaderText="Mã tài khoản" />

                        <asp:BoundField DataField="TenDangNhap"
                            HeaderText="Tên đăng nhập" />

                        <asp:BoundField DataField="HoTen"
                            HeaderText="Họ và tên" />

                        <asp:BoundField DataField="MaSinhVien"
                            HeaderText="Mã sinh viên" />

                        <asp:BoundField DataField="Email"
                            HeaderText="Email" />

                        <asp:BoundField DataField="Lop"
                            HeaderText="Lớp" />

                        <asp:TemplateField HeaderText="Vai trò">
                            <ItemTemplate>
                                <%# Eval("VaiTro").ToString() == "Admin" ? "Quản trị viên" : "Sinh viên" %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Trạng thái">
                            <ItemTemplate>
                                <span class='<%# Convert.ToBoolean(Eval("TrangThai")) ? "account-status-active" : "account-status-locked" %>'>
                                    <%# Convert.ToBoolean(Eval("TrangThai")) ? "Hoạt động" : "Đã khóa" %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="NgayTao"
                            HeaderText="Ngày tạo"
                            DataFormatString="{0:dd/MM/yyyy}"
                            HtmlEncode="false" />

                        <asp:TemplateField HeaderText="Thao tác">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnTrangThai" runat="server"
                                    CssClass="account-action"
                                    CommandName="ToggleStatus"
                                    CommandArgument='<%# Eval("MaTaiKhoan") %>'
                                    CausesValidation="false"
                                    Text='<%# Convert.ToBoolean(Eval("TrangThai")) ? "Khóa tài khoản" : "Mở khóa" %>'
                                    OnClientClick="return confirm('Bạn có chắc muốn thay đổi trạng thái tài khoản này?');" />
                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </div>
    <script type="text/javascript">


        function boDauTiengViet(str) {
            return str.normalize("NFD")
                .replace(/[\u0300-\u036f]/g, "")
                .replace(/đ/g, "d")
                .replace(/Đ/g, "D");
        }

        function locTaiKhoan() {

            var oTimKiem = document.getElementById(
        '<%= txtSearch.ClientID %>');

    var oTrangThai = document.getElementById(
        '<%= ddlTrangThai.ClientID %>');

    var grid = document.getElementById(
        '<%= gvTaiKhoan.ClientID %>');

            if (!grid) return;

            var tuKhoa = boDauTiengViet(
                oTimKiem.value.toLowerCase().trim());

            var trangThai = oTrangThai.value;
            var rows = grid.getElementsByTagName("tr");

            for (var i = 1; i < rows.length; i++) {

                var row = rows[i];

                if (row.cells.length < 8) continue;

                var noiDung = boDauTiengViet(
                    row.innerText.toLowerCase());

                var textTrangThai = row.cells[7].innerText.trim();

                var dungTuKhoa = noiDung.indexOf(tuKhoa) >= 0;

                var dungTrangThai = true;

                if (trangThai == "1") {
                    dungTrangThai =
                        textTrangThai.indexOf("Hoạt động") >= 0;
                }
                else if (trangThai == "0") {
                    dungTrangThai =
                        textTrangThai.indexOf("Đã khóa") >= 0;
                }

                row.style.display =
                    (dungTuKhoa && dungTrangThai) ? "" : "none";
            }
        }

</script>

</asp:Content>
