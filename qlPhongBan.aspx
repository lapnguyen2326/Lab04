<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="qlPhongBan.aspx.cs" Inherits="Lab04.qlPhongBan" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Quản lý Phòng Ban</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        .header {
            background-color: #1a4f8a;
            color: white;
            padding: 10px;
            text-align: center;
        }
        .header h1 {
            margin: 0;
            font-size: 24px;
        }
        .content {
            margin: 20px;
        }
        .dropdown-section {
            margin: 20px 0;
            font-size: 16px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <h1>Lập trình ASP.NET</h1>
            <p style="margin: 5px 0;">Khoa CNTT</p>
        </div>
        <div class="content">
            <h2>QUẢN LÝ PHÒNG BAN</h2>
            
            <!-- SqlDataSource cho PhongBan -->
            <asp:SqlDataSource ID="DSPhongBan" runat="server"
                ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>"
                SelectCommand="SELECT * FROM Phong ORDER BY TenPhong">
            </asp:SqlDataSource>

            <!-- DropDownList để chọn phòng ban -->
            <div class="dropdown-section">
                <strong>Phòng ban -</strong>
                <asp:DropDownList ID="DLPhongBan" runat="server" 
                    DataSourceID="DSPhongBan" 
                    DataTextField="TenPhong" 
                    DataValueField="MaPhong" 
                    AutoPostBack="True"
                    CssClass="dropdown">
                </asp:DropDownList>
            </div>

            <!-- SqlDataSource cho NhanVien theo phòng ban đã chọn -->
            <asp:SqlDataSource ID="DSNhanVienPhongBan" runat="server"
                ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>"
                SelectCommand="SELECT * FROM NhanVien WHERE MaPhong = @MaPhong ORDER BY MaNV"
                DeleteCommand="DELETE FROM NhanVien WHERE MaNV=@MaNV">
                <SelectParameters>
                    <asp:ControlParameter Name="MaPhong" ControlID="DLPhongBan" PropertyName="SelectedValue" Type="Int32" />
                </SelectParameters>
                <DeleteParameters>
                    <asp:Parameter Name="MaNV" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>

            <!-- GridView hiển thị danh sách nhân viên thuộc phòng ban đã chọn -->
            <asp:GridView ID="gvNhanVienPhongBan" runat="server" 
                DataSourceID="DSNhanVienPhongBan" 
                AutoGenerateColumns="False"
                DataKeyNames="MaNV" 
                CellPadding="4" 
                ForeColor="#333333" 
                GridLines="None"
                CssClass="gridview">
                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                <Columns>
                    <asp:BoundField DataField="MaNV" HeaderText="Mã nhân viên" ReadOnly="True" SortExpression="MaNV" />
                    <asp:BoundField DataField="HoNV" HeaderText="Họ nhân viên" SortExpression="HoNV" />
                    <asp:BoundField DataField="TenNV" HeaderText="Tên nhân viên" SortExpression="TenNV" />
                    <asp:CheckBoxField DataField="PHAI" HeaderText="Giới tính" SortExpression="PHAI" />
                    <asp:BoundField DataField="NgaySinh" HeaderText="Ngày sinh" DataFormatString="{0:dd/MM/yyyy}" SortExpression="NgaySinh" />
                    <asp:BoundField DataField="NoiSinh" HeaderText="Nơi sinh" SortExpression="NoiSinh" />
                    <asp:BoundField DataField="MaPhong" HeaderText="Mã phòng" SortExpression="MaPhong" />
                    <asp:CommandField ShowDeleteButton="True" ButtonType="Button" DeleteText="Delete" />
                </Columns>
                <EditRowStyle BackColor="#999999" />
                <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
            </asp:GridView>
        </div>
    </form>
</body>
</html>
