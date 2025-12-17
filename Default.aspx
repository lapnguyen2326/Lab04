<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Lab04.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>DEMO QUẢN LÝ NHÂN VIÊN</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f5f5f5;
        }
        .container {
            width: 80%;
            margin: 20px auto;
            text-align: center;
        }
        h1 {
            color: #1a4f8a;
            margin-bottom: 30px;
        }
        .box {
            display: inline-block;
            border: 1px solid #ccc;
            padding: 30px;
            margin-top: 20px;
            text-align: left;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            background-color: white;
            border-radius: 5px;
        }
        .box-title {
            font-weight: bold;
            margin-bottom: 15px;
            font-size: 16px;
            color: #333;
        }
        .box a {
            display: block;
            margin: 12px 0;
            font-weight: bold;
            text-decoration: none;
            color: #1a4f8a;
            font-size: 14px;
            padding: 8px;
            border-radius: 3px;
            transition: background-color 0.3s;
        }
        .box a:hover {
            background-color: #f0f0f0;
        }
        .box img.icon {
            width: 24px;
            height: 24px;
            vertical-align: middle;
            margin-right: 10px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>DEMO QUẢN LÝ NHÂN VIÊN</h1>
            <hr />
            <div class="box">
                <div class="box-title">Chức năng</div>
                <div>
                    <a href="qlNhanVien.aspx">
                        <img class="icon" src="Images/icon_users.gif" alt="Quản lý nhân viên" />
                        Quản lý nhân viên
                    </a>
                    <a href="qlPhongBan.aspx">
                        <img class="icon" src="Images/Group.gif" alt="Quản lý phòng ban" />
                        Quản lý phòng ban
                    </a>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
