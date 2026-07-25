<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ExamRegistration.aspx.cs" Inherits="ExamRegistration" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Exam Registration - AIT Portal</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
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
            margin-left: 240px;
            padding: 30px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            display: block;
            font-weight: bold;
            margin-bottom: 5px;
        }

        input, select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .btn {
            padding: 10px 20px;
            background-color: #007acc;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .btn:hover {
            background-color: #005fa3;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sidebar">
            <a href="StudentDashboard.aspx">Dashboard</a>
            <a href="ExamRegistration.aspx">Exam Registration</a>
            <a href="ViewResults.aspx">View Results</a>
            <asp:Button ID="btnBack" runat="server" Text="Logout" CssClass="btn" OnClick="btnBack_Click" Style="margin: 10px 20px; width: 80%;" />
        </div>

        <div class="main">
            <h2>Exam Registration Form</h2>
            <div class="form-group">
                <label for="txtName">Student Name:</label>
                <asp:TextBox ID="txtName" runat="server" />
            </div>
            <div class="form-group">
                <label for="txtRollNo">Roll No:</label>
                <asp:TextBox ID="txtRollNo" runat="server" />
            </div>
            <div class="form-group">
                <label for="txtProgressCode">Progress Code:</label>
                <asp:TextBox ID="txtProgressCode" runat="server" />
            </div>
            <div class="form-group">
                <label for="ddlMainCourse">Main Course:</label>
                <asp:DropDownList ID="ddlMainCourse" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlMainCourse_SelectedIndexChanged">
                    <asp:ListItem Text="-- Select --" />
                    <asp:ListItem>DSD-06</asp:ListItem>
                    <asp:ListItem>DSD-12</asp:ListItem>
                    <asp:ListItem>DSD-12 v3.0</asp:ListItem>
                    <asp:ListItem>Data Science</asp:ListItem>
                    <asp:ListItem>MERN STACK</asp:ListItem>
                    <asp:ListItem>Single Course</asp:ListItem>
                    <asp:ListItem>Diploma in Cloud Computing with AI [DCC+AI]</asp:ListItem>
                    <asp:ListItem>Cybersecurity Professional</asp:ListItem>
                    <asp:ListItem>CCNA Training v1.1</asp:ListItem>
                    <asp:ListItem>Linux Administration</asp:ListItem>
                    <asp:ListItem>AWS Cloud Associate</asp:ListItem>
                    <asp:ListItem>Azure Cloud Administrator</asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="form-group">
                <label for="ddlSubCourse">Sub Course:</label>
                <asp:DropDownList ID="ddlSubCourse" runat="server" />
            </div>
            <div class="form-group">
                <label for="chkAutoAttempt">Auto Attempt:</label>
                <asp:CheckBox ID="chkAutoAttempt" runat="server" />
            </div>
            <div class="form-group">
                <label for="txtExamDate">Exam Date:</label>
                <asp:TextBox ID="txtExamDate" runat="server" TextMode="Date" />
            </div>
            <div class="form-group">
                <asp:Button ID="btnSubmit" runat="server" Text="Register Exam" CssClass="btn" OnClick="btnSubmit_Click" />
            </div>
        </div>
    </form>
</body>
</html>
