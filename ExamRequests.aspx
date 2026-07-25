<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ExamRequests.aspx.cs" Inherits="ExamRequests" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Student Exam Requests - AIT Portal</title>
    <style>
        body {
            margin: 0;
            font-family: Arial;
            background: #f2f2f2;
        }

        .sidebar {
            width: 220px;
            height: 100vh;
            background-color: #2c3e50;
            position: fixed;
            top: 0;
            left: 0;
            color: white;
            padding-top: 60px;
        }

        .sidebar h3 {
            text-align: center;
            margin-bottom: 30px;
        }

        .sidebar a {
            display: block;
            color: white;
            padding: 12px 20px;
            text-decoration: none;
            transition: 0.3s;
        }

        .sidebar a:hover {
            background-color: #34495e;
            padding-left: 30px;
        }

        .main {
            margin-left: 220px;
            padding: 30px;
        }

        .welcome {
            font-size: 18px;
            margin-bottom: 20px;
        }

        .logout-btn {
            background-color: crimson;
            color: white;
            padding: 8px 20px;
            border: none;
            border-radius: 5px;
            float: right;
            cursor: pointer;
            transition: 0.3s;
        }

        .logout-btn:hover {
            background-color: darkred;
        }

        .grid {
            margin-top: 20px;
            width: 100%;
            border-collapse: collapse;
        }

        .grid th, .grid td {
            border: 1px solid #ccc;
            padding: 10px;
            text-align: center;
        }

        .grid th {
            background-color: #007acc;
            color: white;
        }

        .grid tr:hover {
            background-color: #f1f1f1;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sidebar">
            <h3>AIT Student</h3>
            <a href="StudentDashboard.aspx">Dashboard</a>
            <a href="ExamRequests.aspx">Exam Requests</a>
            <a href="ViewResults.aspx">View Results</a>
            <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" />
        </div>

        <div class="main">
            <div class="welcome">
                Welcome, <asp:Label ID="lblStudent" runat="server" Text=""></asp:Label>!
            </div>

            <asp:GridView ID="gvExamRequests" runat="server" AutoGenerateColumns="True"
                CssClass="grid" />
        </div>
    </form>
</body>
</html>
<%--  --%>