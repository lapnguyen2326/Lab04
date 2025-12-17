<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="qlNhanVien.aspx.cs" Inherits="Lab04.qlNhanVien" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Quản lý Nhân Viên</title>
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
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <h1>Lập trình ASP.NET</h1>
            <p style="margin: 5px 0;">Khoa CNTT</p>
        </div>
        <div class="content">
            <h2>DANH SÁCH NHÂN VIÊN</h2>
            
            <!-- SqlDataSource cho NhanVien -->
            <asp:SqlDataSource ID="dsNhanVien" runat="server"
                ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>"
                SelectCommand="SELECT * FROM NhanVien ORDER BY MaNV"
                UpdateCommand="UPDATE NhanVien SET HoNV=@HoNV, TenNV=@TenNV, PHAI=@PHAI, NgaySinh=@NgaySinh, NoiSinh=@NoiSinh, MaPhong=@MaPhong WHERE MaNV=@MaNV"
                DeleteCommand="DELETE FROM NhanVien WHERE MaNV=@MaNV">
                <UpdateParameters>
                    <asp:Parameter Name="HoNV" Type="String" />
                    <asp:Parameter Name="TenNV" Type="String" />
                    <asp:Parameter Name="PHAI" Type="Boolean" />
                    <asp:Parameter Name="NgaySinh" Type="DateTime" />
                    <asp:Parameter Name="NoiSinh" Type="String" />
                    <asp:Parameter Name="MaPhong" Type="Int32" />
                    <asp:Parameter Name="MaNV" Type="Int32" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="MaNV" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>

            <!-- GridView hiển thị danh sách nhân viên -->
            <asp:GridView ID="gvNhanVien" runat="server" 
                DataSourceID="dsNhanVien" 
                AutoGenerateColumns="False"
                DataKeyNames="MaNV" 
                AllowPaging="True" 
                PageSize="10"
                CellPadding="4" 
                ForeColor="#333333" 
                GridLines="None"
                CssClass="gridview">
                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                <Columns>
                    <asp:BoundField DataField="MaNV" HeaderText="Mã nhân viên" ReadOnly="True" SortExpression="MaNV" />
                    <asp:BoundField DataField="HoNV" HeaderText="Họ nhân viên" SortExpression="HoNV" />
                    <asp:BoundField DataField="TenNV" HeaderText="Tên nhân viên" SortExpression="TenNV" />
                    <asp:CheckBoxField DataField="PHAI" HeaderText="Phái" SortExpression="PHAI" />
                    <asp:BoundField DataField="NgaySinh" HeaderText="Ngày sinh" DataFormatString="{0:dd/MM/yyyy}" SortExpression="NgaySinh" />
                    <asp:BoundField DataField="NoiSinh" HeaderText="Nơi sinh" SortExpression="NoiSinh" />
                    <asp:BoundField DataField="MaPhong" HeaderText="Mã phòng" SortExpression="MaPhong" />
                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" ButtonType="Button" 
                        EditText="Edit" UpdateText="Update" CancelText="Cancel" DeleteText="Delete" />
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
