
<%@ Page Title="Quản lý danh mục sách"
    Language="C#"
    MasterPageFile="Admin.master"
    AutoEventWireup="true"
    CodeBehind="QuanLyDanhMuc.aspx.cs"
    Inherits="QLTraoDoiSachSinhVien.Admin.QuanLyDanhMuc" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
.category-page {
    width:100%;
    padding:10px 0 30px;
    color:#1e293b;
    box-sizing:border-box;
}
.category-page * { box-sizing:border-box; }

.category-header { margin-bottom:25px; }
.category-header h2 {
    margin:0 0 8px;
    font-size:28px;
    font-weight:700;
    color:#1e293b;
}
.category-header p {
    margin:0;
    font-size:14px;
    color:#64748b;
}

.category-stats {
    display:grid;
    grid-template-columns:repeat(3,minmax(0,1fr));
    gap:18px;
    margin-bottom:25px;
}
.category-stat {
    background:#fff;
    border:1px solid #e2e8f0;
    border-radius:12px;
    padding:22px;
    box-shadow:0 2px 8px rgba(15,23,42,.04);
}
.category-stat p {
    margin:0 0 12px;
    font-size:14px;
    color:#64748b;
}
.category-stat h3 {
    margin:0;
    font-size:30px;
    font-weight:700;
    color:#1e293b;
}

.category-card {
    background:#fff;
    border:1px solid #e2e8f0;
    border-radius:12px;
    padding:24px;
    box-shadow:0 2px 8px rgba(15,23,42,.04);
    margin-bottom:25px;
}
.category-card-header { margin-bottom:22px; }
.category-card-header h3 {
    margin:0 0 7px;
    font-size:20px;
    font-weight:700;
}
.category-card-header p {
    margin:0;
    font-size:14px;
    color:#64748b;
}

.category-form {
    display:grid;
    grid-template-columns:1fr 1.5fr;
    gap:18px;
}
.category-form-group {
    display:flex;
    flex-direction:column;
    gap:8px;
}
.category-form-group label {
    font-size:14px;
    font-weight:600;
    color:#334155;
}

.category-input {
    width:100%;
    min-height:42px;
    padding:10px 14px;
    border:1px solid #cbd5e1;
    border-radius:8px;
    font-size:14px;
    outline:none;
    background:#fff;
    color:#1e293b;
}
.category-input:focus {
    border-color:#2563eb;
    box-shadow:0 0 0 3px rgba(37,99,235,.10);
}

.category-actions {
    display:flex;
    gap:10px;
    flex-wrap:wrap;
    margin-top:20px;
}
.category-btn {
    min-height:42px;
    padding:0 20px;
    border-radius:8px;
    border:none;
    font-size:14px;
    font-weight:600;
    cursor:pointer;
    transition:.2s;
}
.category-btn-primary {
    background:#2563eb;
    color:#fff;
}
.category-btn-primary:hover { background:#1d4ed8; }
.category-btn-secondary {
    background:#f1f5f9;
    color:#334155;
    border:1px solid #cbd5e1;
}
.category-btn-secondary:hover { background:#e2e8f0; }

/* Thanh tìm kiếm */
.category-filter {
    display:flex;
    flex-wrap:wrap;
    gap:12px;
    margin-bottom:20px;
    align-items:center;
}
.category-search {
    flex:1 1 250px;
    min-width:180px;
}
.category-select {
    flex:0 1 200px;
    min-width:160px;
}
.category-search-btn {
    min-height:42px;
    padding:0 20px;
    border:none;
    border-radius:8px;
    background:#2563eb;
    color:#fff;
    font-size:14px;
    font-weight:600;
    cursor:pointer;
    white-space:nowrap;
}
.category-search-btn:hover { background:#1d4ed8; }
.category-reset-btn {
    min-height:42px;
    padding:0 20px;
    border:1px solid #cbd5e1;
    border-radius:8px;
    background:#f1f5f9;
    color:#334155;
    font-size:14px;
    font-weight:600;
    cursor:pointer;
    white-space:nowrap;
}
.category-reset-btn:hover { background:#e2e8f0; }

.category-message {
    display:block;
    padding:12px 15px;
    margin-bottom:16px;
    border-radius:8px;
    font-size:14px;
}

.category-table-wrap {
    width:100%;
    overflow-x:auto;
    border:1px solid #e2e8f0;
    border-radius:8px;
}
.category-table {
    width:100%;
    min-width:750px;
    border-collapse:collapse;
    font-size:14px;
    background:#fff;
}
.category-table th {
    padding:15px 12px;
    background:#f8fafc;
    color:#475569;
    font-weight:700;
    text-align:left;
    border-bottom:1px solid #e2e8f0;
    white-space:nowrap;
}
.category-table td {
    padding:14px 12px;
    color:#334155;
    border-bottom:1px solid #f1f5f9;
    vertical-align:middle;
}
.category-table tr:hover td { background:#f8fafc; }
.category-table tr:last-child td { border-bottom:none; }

.category-active {
    display:inline-block;
    padding:5px 10px;
    border-radius:20px;
    background:#dcfce7;
    color:#166534;
    font-size:12px;
    font-weight:600;
    white-space:nowrap;
}
.category-locked {
    display:inline-block;
    padding:5px 10px;
    border-radius:20px;
    background:#fee2e2;
    color:#991b1b;
    font-size:12px;
    font-weight:600;
    white-space:nowrap;
}
.category-action {
    display:inline-block;
    padding:7px 12px;
    margin-right:5px;
    border-radius:6px;
    background:#eff6ff;
    color:#1d4ed8;
    font-size:13px;
    font-weight:600;
    text-decoration:none;
    white-space:nowrap;
}
.category-action:hover {
    background:#dbeafe;
    text-decoration:none;
}

@media(max-width:900px) {
    .category-stats { grid-template-columns:1fr; }
    .category-form { grid-template-columns:1fr; }
}
@media(max-width:600px) {
    .category-card { padding:16px; }
    .category-header h2 { font-size:23px; }
    .category-filter { flex-direction:column; align-items:stretch; }
    .category-search,.category-select {
        width:100%;
        flex:1 1 auto;
    }
    .category-filter button { width:100%; }
    .category-actions .category-btn { width:100%; }
}
</style>

<div class="category-page">

    <!-- Tiêu đề -->
    <div class="category-header">
        <h2>Quản lý danh mục sách</h2>
        <p>Quản lý các danh mục sách được sử dụng trong hệ thống trao đổi sách sinh viên.</p>
    </div>

    <!-- Thống kê -->
    <div class="category-stats">

        <div class="category-stat">
            <p>Tổng danh mục</p>
            <h3>
                <asp:Label ID="lblTongDanhMuc" runat="server" Text="0" />
            </h3>
        </div>

        <div class="category-stat">
            <p>Đang hoạt động</p>
            <h3>
                <asp:Label ID="lblDangHoatDong" runat="server" Text="0" />
            </h3>
        </div>

        <div class="category-stat">
            <p>Ngừng hoạt động</p>
            <h3>
                <asp:Label ID="lblNgungHoatDong" runat="server" Text="0" />
            </h3>
        </div>

    </div>

    <!-- Form thêm sửa -->
    <div class="category-card">

        <div class="category-card-header">
            <h3>
                <asp:Label ID="lblTieuDeForm" runat="server"
                    Text="Thêm danh mục mới" />
            </h3>
            <p>Nhập thông tin danh mục sách để thêm mới hoặc chỉnh sửa.</p>
        </div>

        <asp:HiddenField ID="hfMaDanhMuc" runat="server" Value="0" />

        <div class="category-form">

            <div class="category-form-group">
                <label for="<%= txtTenDanhMuc.ClientID %>">Tên danh mục</label>

                <asp:TextBox ID="txtTenDanhMuc" runat="server"
                    CssClass="category-input"
                    MaxLength="100"
                    placeholder="Nhập tên danh mục..." />
            </div>

            <div class="category-form-group">
                <label for="<%= txtMoTa.ClientID %>">Mô tả danh mục</label>

                <asp:TextBox ID="txtMoTa" runat="server"
                    CssClass="category-input"
                    MaxLength="255"
                    placeholder="Nhập mô tả danh mục..."
                    TextMode="MultiLine"
                    Rows="2" />
            </div>

        </div>

        <div class="category-actions">

            <asp:Button ID="btnThem" runat="server"
                Text="Thêm danh mục"
                CssClass="category-btn category-btn-primary"
                OnClick="btnThem_Click" />

            <asp:Button ID="btnCapNhat" runat="server"
                Text="Cập nhật danh mục"
                CssClass="category-btn category-btn-primary"
                OnClick="btnCapNhat_Click"
                Visible="false" />

            <asp:Button ID="btnHuy" runat="server"
                Text="Hủy chỉnh sửa"
                CssClass="category-btn category-btn-secondary"
                OnClick="btnHuy_Click"
                Visible="false"
                CausesValidation="false" />

            <asp:Button ID="btnXoaForm" runat="server"
                Text="Làm mới biểu mẫu"
                CssClass="category-btn category-btn-secondary"
                OnClick="btnXoaForm_Click"
                CausesValidation="false" />

        </div>

    </div>

    <!-- Danh sách -->
    <div class="category-card">

        <div class="category-card-header">
            <h3>Danh sách danh mục</h3>
            <p>Tìm kiếm, chỉnh sửa và quản lý trạng thái danh mục sách.</p>
        </div>

        <!-- Tìm kiếm và lọc -->
        <div class="category-filter">

            <asp:TextBox ID="txtTimDanhMuc" runat="server"
                CssClass="category-input category-search"
                placeholder="Tìm tên danh mục hoặc mô tả..."
                onkeyup="locDanhMuc();" />

            <asp:Button ID="btnTimKiem" runat="server"
                Text="🔍 Tìm kiếm"
                CssClass="category-search-btn"
                OnClientClick="locDanhMuc(); return false;"
                CausesValidation="false" />

            <asp:Button ID="btnLamMoi" runat="server"
                Text="↻ Làm mới"
                CssClass="category-reset-btn"
                OnClick="btnLamMoi_Click"
                CausesValidation="false" />

            <asp:DropDownList ID="ddlLocTrangThai" runat="server"
                CssClass="category-input category-select"
                onchange="locDanhMuc();">
                <asp:ListItem Text="Tất cả trạng thái" Value="All" />
                <asp:ListItem Text="Đang hoạt động" Value="1" />
                <asp:ListItem Text="Ngừng hoạt động" Value="0" />
            </asp:DropDownList>

        </div>

        <asp:Label ID="lblThongBao" runat="server"
            Visible="false"
            CssClass="category-message" />

        <div class="category-table-wrap">

            <asp:GridView ID="gvDanhMuc" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="MaDanhMuc"
                CssClass="category-table"
                GridLines="None"
                EmptyDataText="Chưa có danh mục sách nào."
                OnRowCommand="gvDanhMuc_RowCommand">

                <Columns>

                    <asp:BoundField DataField="MaDanhMuc"
                        HeaderText="Mã danh mục" />

                    <asp:BoundField DataField="TenDanhMuc"
                        HeaderText="Tên danh mục" />

                    <asp:BoundField DataField="MoTa"
                        HeaderText="Mô tả" />

                    <asp:TemplateField HeaderText="Trạng thái">
                        <ItemTemplate>
                            <span class='<%# Convert.ToBoolean(Eval("TrangThai")) ? "category-active" : "category-locked" %>'>
                                <%# Convert.ToBoolean(Eval("TrangThai")) ? "Hoạt động" : "Ngừng hoạt động" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Thao tác">
                        <ItemTemplate>

                            <asp:LinkButton ID="btnSua" runat="server"
                                CssClass="category-action"
                                Text="Sửa"
                                CommandName="SuaDanhMuc"
                                CommandArgument='<%# Eval("MaDanhMuc") %>'
                                CausesValidation="false" />

                            <asp:LinkButton ID="btnTrangThai" runat="server"
                                CssClass="category-action"
                                Text='<%# Convert.ToBoolean(Eval("TrangThai")) ? "Ngừng hoạt động" : "Kích hoạt" %>'
                                CommandName="ToggleStatus"
                                CommandArgument='<%# Eval("MaDanhMuc") %>'
                                CausesValidation="false"
                                OnClientClick="return confirm('Bạn có chắc muốn thay đổi trạng thái danh mục này?');" />

                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>

    </div>

</div>

<!-- Tìm kiếm trực tiếp không phân biệt hoa thường và dấu -->
<script type="text/javascript">

    function boDauDanhMuc(str) {
        return str.normalize("NFD")
            .replace(/[\u0300-\u036f]/g, "")
            .replace(/đ/g, "d")
            .replace(/Đ/g, "D");
    }

    function locDanhMuc() {

        var oTimKiem = document.getElementById(
            '<%= txtTimDanhMuc.ClientID %>');

        var oTrangThai = document.getElementById(
            '<%= ddlLocTrangThai.ClientID %>');

        var grid = document.getElementById(
            '<%= gvDanhMuc.ClientID %>');

        if (!grid) return;

        var tuKhoa = boDauDanhMuc(
            oTimKiem.value.toLowerCase().trim());

        var trangThai = oTrangThai.value;

        var rows = grid.getElementsByTagName("tr");

        for (var i = 1; i < rows.length; i++) {

            var row = rows[i];

            if (row.cells.length < 4) continue;

            var noiDung = boDauDanhMuc(
                row.innerText.toLowerCase());

            var textTrangThai = row.cells[3].innerText.trim();

            var dungTuKhoa = noiDung.indexOf(tuKhoa) >= 0;

            var dungTrangThai = true;

            if (trangThai == "1") {
                dungTrangThai =
                    textTrangThai.indexOf("Hoạt động") >= 0;
            }
            else if (trangThai == "0") {
                dungTrangThai =
                    textTrangThai.indexOf("Ngừng hoạt động") >= 0;
            }

            row.style.display =
                (dungTuKhoa && dungTrangThai) ? "" : "none";
        }
    }

</script>

</asp:Content>
