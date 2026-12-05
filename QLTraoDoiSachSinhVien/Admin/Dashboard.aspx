<%@ Page Title="Dashboard" Language="C#" MasterPageFile="Admin.master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="QLTraoDoiSachSinhVien.Admin.Dashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="dashboard">

        <!-- HERO -->
        <div class="dashboard-heading">
            <div>
                <h1>Xin chào, Quản trị viên 👋</h1>
                <p>Đây là tổng quan hoạt động của nền tảng BookExchange.</p>
            </div>

            <div class="dashboard-date">
                <span class="green-dot"></span> Hệ thống đang hoạt động
            </div>
        </div>

        <!-- STATISTICS -->
        <div class="stats-container">

            <div class="stat-card blue">
                <div class="stat-top">
                    <span>Tổng tài khoản</span>
                    <div class="stat-icon">
                        <svg class="ico" viewBox="0 0 24 24"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                    </div>
                </div>
                <div class="stat-value">
                    <asp:Label ID="lblTaiKhoan" runat="server" Text="0" />
                </div>
                <div class="stat-footer">Người dùng toàn hệ thống</div>
            </div>

            <div class="stat-card purple">
                <div class="stat-top">
                    <span>Tổng tin đăng</span>
                    <div class="stat-icon">
                        <svg class="ico" viewBox="0 0 24 24"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><path d="M14 2v6h6"/><line x1="8" y1="13" x2="16" y2="13"/><line x1="8" y1="17" x2="16" y2="17"/></svg>
                    </div>
                </div>
                <div class="stat-value">
                    <asp:Label ID="lblTinDang" runat="server" Text="0" />
                </div>
                <div class="stat-footer">Tin bán và trao đổi sách</div>
            </div>

            <div class="stat-card green">
                <div class="stat-top">
                    <span>Tổng đơn hàng</span>
                    <div class="stat-icon">
                        <svg class="ico" viewBox="0 0 24 24"><path d="M17 1l4 4-4 4"/><path d="M3 11V9a4 4 0 0 1 4-4h14"/><path d="M7 23l-4-4 4-4"/><path d="M21 13v2a4 4 0 0 1-4 4H3"/></svg>
                    </div>
                </div>
                <div class="stat-value">
                    <asp:Label ID="lblDonHang" runat="server" Text="0" />
                </div>
                <div class="stat-footer">Giao dịch trên hệ thống</div>
            </div>

            <div class="stat-card orange">
                <div class="stat-top">
                    <span>Báo cáo chờ xử lý</span>
                    <div class="stat-icon">
                        <svg class="ico" viewBox="0 0 24 24"><path d="M4 15s1-1 4-1 5 2 8 2 4-1 4-1V3s-1 1-4 1-5-2-8-2-4 1-4 1z"/><line x1="4" y1="22" x2="4" y2="15"/></svg>
                    </div>
                </div>
                <div class="stat-value">
                    <asp:Label ID="lblBaoCao" runat="server" Text="0" />
                </div>
                <div class="stat-footer">Vi phạm cần xem xét</div>
            </div>

        </div>

        <!-- MAIN DASHBOARD -->
        <div class="dashboard-grid">

            <div class="dashboard-panel">
                <div class="panel-heading">
                    <div>
                        <h3>Hoạt động quản trị</h3>
                        <p>Các chức năng vận hành hệ thống</p>
                    </div>
                </div>

                <div class="quick-actions">

                    <a href="QuanLyTaiKhoan.aspx" class="action-item">
                        <div class="action-icon blue-bg">
                            <svg class="ico" viewBox="0 0 24 24"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                        </div>
                        <div>
                            <strong>Quản lý tài khoản</strong>
                            <p>Xem và quản lý người dùng</p>
                        </div>
                        <span class="action-arrow"><svg class="ico" viewBox="0 0 24 24"><path d="m9 18 6-6-6-6"/></svg></span>
                    </a>

                    <a href="QuanLyDanhMuc.aspx" class="action-item">
                        <div class="action-icon purple-bg">
                            <svg class="ico" viewBox="0 0 24 24"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                        </div>
                        <div>
                            <strong>Danh mục sách</strong>
                            <p>Quản lý phân loại sách</p>
                        </div>
                        <span class="action-arrow"><svg class="ico" viewBox="0 0 24 24"><path d="m9 18 6-6-6-6"/></svg></span>
                    </a>

                    <a href="KiemDuyetTinDang.aspx" class="action-item">
                        <div class="action-icon green-bg">
                            <svg class="ico" viewBox="0 0 24 24"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/><path d="m9 12 2 2 4-4"/></svg>
                        </div>
                        <div>
                            <strong>Kiểm duyệt tin đăng</strong>
                            <p>Kiểm tra nội dung người dùng</p>
                        </div>
                        <span class="action-arrow"><svg class="ico" viewBox="0 0 24 24"><path d="m9 18 6-6-6-6"/></svg></span>
                    </a>

                    <a href="BaoCaoViPham.aspx" class="action-item">
                        <div class="action-icon orange-bg">
                            <svg class="ico" viewBox="0 0 24 24"><path d="M4 15s1-1 4-1 5 2 8 2 4-1 4-1V3s-1 1-4 1-5-2-8-2-4 1-4 1z"/><line x1="4" y1="22" x2="4" y2="15"/></svg>
                        </div>
                        <div>
                            <strong>Báo cáo vi phạm</strong>
                            <p>Tiếp nhận và xử lý báo cáo</p>
                        </div>
                        <span class="action-arrow"><svg class="ico" viewBox="0 0 24 24"><path d="m9 18 6-6-6-6"/></svg></span>
                    </a>

                </div>
            </div>

            <div class="dashboard-panel">
                <div class="panel-heading">
                    <div>
                        <h3>Tình trạng hệ thống</h3>
                        <p>Thông tin vận hành hiện tại</p>
                    </div>
                    <span class="system-badge"><span class="green-dot"></span> Hoạt động</span>
                </div>

                <div class="system-info">
                    <div class="system-row">
                        <span>Máy chủ ứng dụng</span>
                        <strong><span class="green-dot"></span> Đang chạy</strong>
                    </div>

                    <div class="system-row">
                        <span>Cơ sở dữ liệu</span>
                        <strong><span class="green-dot"></span> Đã kết nối</strong>
                    </div>

                    <div class="system-row">
                        <span>Website</span>
                        <strong>BookExchange</strong>
                    </div>

                    <div class="system-note">
                        <svg class="ico" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><line x1="12" y1="16" x2="12" y2="12"/><line x1="12" y1="8" x2="12.01" y2="8"/></svg>
                        <p>Quản trị viên nên thường xuyên kiểm tra tin đăng và báo cáo vi phạm để duy trì môi trường trao đổi sách an toàn.</p>
                    </div>
                </div>
            </div>

        </div>

    </div>

</asp:Content>
