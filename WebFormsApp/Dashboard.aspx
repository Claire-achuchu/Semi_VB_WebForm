<%@ Page Language="VB" AutoEventWireup="true" CodeBehind="Dashboard.aspx.vb" Inherits="WebFormsApp.Dashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dashboard - Coffee Theme</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #8B4513 0%, #D2691E 50%, #A0522D 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            background: #FFF8DC;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 15px 50px rgba(0,0,0,0.4);
            max-width: 800px;
            margin: 50px auto;
            animation: slideIn 0.5s ease;
            border: 3px solid #8B4513;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .logo-section {
            text-align: center;
            margin-bottom: 30px;
        }

        .logo-icon {
            font-size: 60px;
            color: #6F4E37;
            margin-bottom: 10px;
        }

        .dashboard-header {
            text-align: center;
            border-bottom: 3px solid #8B4513;
            padding-bottom: 20px;
            margin-bottom: 30px;
        }

        .dashboard-header h1 {
            color: #6F4E37;
            margin-bottom: 10px;
            font-size: 32px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .welcome-text {
            color: #8B4513;
            font-size: 18px;
        }

        .user-info-card {
            background: white;
            padding: 25px;
            border-radius: 15px;
            margin-bottom: 25px;
            border: 2px solid #D2B48C;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        }

        .user-info-card h3 {
            color: #6F4E37;
            margin-bottom: 15px;
            font-size: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .info-item {
            padding: 12px 0;
            border-bottom: 1px solid #D2B48C;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .info-item:last-child {
            border-bottom: none;
        }

        .info-item i {
            color: #8B4513;
            width: 20px;
        }

        .info-label {
            font-weight: 600;
            color: #8B4513;
            min-width: 120px;
        }

        .info-value {
            color: #5D4037;
            font-weight: 500;
        }

        .btn-logout {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #696969 0%, #808080 100%);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            text-transform: uppercase;
            letter-spacing: 1px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .btn-logout:hover {
            background: linear-gradient(135deg, #555555 0%, #696969 100%);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }

        .alert {
            padding: 12px 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 10px;
            animation: slideIn 0.3s ease;
        }

        .alert-success {
            background: #DFF2BF;
            color: #4F8A10;
            border: 2px solid #4F8A10;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="logo-section">
                <div class="logo-icon">
                    <i class="fas fa-coffee"></i>
                </div>
            </div>

            <asp:Panel ID="pnlMessage" runat="server" Visible="false">
                <div id="divMessage" runat="server" class="alert alert-success"></div>
            </asp:Panel>

            <div class="dashboard-header">
                <h1><i class="fas fa-chart-line"></i> Dashboard</h1>
                <p class="welcome-text">Hello, <strong><asp:Label ID="lblName" runat="server"></asp:Label></strong>! Welcome back.</p>
            </div>

            <div class="user-info-card">
                <h3>
                    <i class="fas fa-user-circle"></i> User Information
                </h3>
                <div class="info-item">
                    <i class="fas fa-user"></i>
                    <span class="info-label">Username:</span>
                    <span class="info-value"><asp:Label ID="lblUsername" runat="server"></asp:Label></span>
                </div>
                <div class="info-item">
                    <i class="fas fa-id-card"></i>
                    <span class="info-label">Full Name:</span>
                    <span class="info-value"><asp:Label ID="lblFullName" runat="server"></asp:Label></span>
                </div>
                <div class="info-item">
                    <i class="fas fa-envelope"></i>
                    <span class="info-label">Email:</span>
                    <span class="info-value"><asp:Label ID="lblEmail" runat="server"></asp:Label></span>
                </div>
                <div class="info-item">
                    <i class="fas fa-clock"></i>
                    <span class="info-label">Login Time:</span>
                    <span class="info-value"><asp:Label ID="lblLoginTime" runat="server"></asp:Label></span>
                </div>
            </div>

            <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn-logout" OnClick="btnLogout_Click" CausesValidation="false" />
        </div>
    </form>
</body>
</html>