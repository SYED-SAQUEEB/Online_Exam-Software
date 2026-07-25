<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AssignExam.aspx.cs" Inherits="AssignExam" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Assign Exam - Admin Panel</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <!-- Tailwind CDN for quick utility styling -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- SweetAlert2 -->
    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <!-- FontAwesome -->
    <script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f0f4f8;
        }

        .form-card {
            background-color: white;
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            padding: 30px;
            transition: all 0.3s ease;
        }

        .form-card:hover {
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }

        .form-control {
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 8px;
            width: 100%;
            margin-bottom: 15px;
        }

        .btn-primary {
            background-color: #3b82f6;
            color: white;
            padding: 12px 24px;
            border-radius: 8px;
            border: none;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .btn-primary:hover {
            background-color: #2563eb;
        }

        .btn-secondary {
            background-color: #6b7280;
            color: white;
            padding: 10px 20px;
            border-radius: 8px;
            border: none;
            font-weight: 500;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .btn-secondary:hover {
            background-color: #4b5563;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="flex min-h-screen">

            <!-- Sidebar -->
            <aside class="w-64 bg-gray-800 text-white p-6 flex flex-col justify-between">
                <div>
                    <h2 class="text-2xl font-bold text-blue-400 mb-8"><i class="fas fa-user-shield mr-2"></i>Admin Panel</h2>
                    <ul class="space-y-4">
                        <li><a href="AdminDashboard.aspx" class="block hover:text-blue-300"><i class="fas fa-tachometer-alt mr-2"></i>Dashboard</a></li>
                        <li><a href="CreateAssignExams.aspx" class="block hover:text-blue-300"><i class="fas fa-plus-circle mr-2"></i>Create Exams</a></li>
                        <li><a href="AssignExam.aspx" class="block text-blue-300"><i class="fas fa-user-edit mr-2"></i>Assign Exam</a></li>
                        <li><a href="#" class="block hover:text-red-400"><i class="fas fa-sign-out-alt mr-2"></i>Logout</a></li>
                    </ul>
                </div>
                <div class="text-sm text-gray-400 text-center mt-8">
                    &copy; 2025 AIT Exam System
                </div>
            </aside>

            <!-- Main Content -->
            <main class="flex-1 p-10 bg-gray-100">
                <div class="max-w-xl mx-auto form-card">
                    <h2 class="text-3xl font-bold text-blue-500 mb-6"><i class="fas fa-user-plus mr-2"></i>Assign Exam</h2>

                    <asp:TextBox ID="txtStudentID" runat="server" CssClass="form-control" Placeholder="Student ID or Email" AutoPostBack="true" OnTextChanged="txtStudentID_TextChanged" />

                    <asp:TextBox ID="txtStudentName" runat="server" CssClass="form-control" Placeholder="Student Name" ReadOnly="true" />
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Placeholder="Email" ReadOnly="true" />
                    <asp:TextBox ID="txtContact" runat="server" CssClass="form-control" Placeholder="Contact Number" ReadOnly="true" />

                    <asp:DropDownList ID="txtExamName" runat="server" CssClass="form-control">
                        <asp:ListItem Text="-- Select Exam --" Value=""></asp:ListItem>
                        <asp:ListItem Text="DSD-06 - C" />
                        <asp:ListItem Text="DSD-06 - C++" />
                        <asp:ListItem Text="DSD-06 - Java" />
                        <asp:ListItem Text="DSD-06 - SQL" />
                        <asp:ListItem Text="DSD-06 - C#" />
                        <asp:ListItem Text="DSD-06 - HTML" />
                        <asp:ListItem Text="DSD-06 - CSS" />
                        <asp:ListItem Text="DSD-06 - JavaScript" />
                        <asp:ListItem Text="DSD-12 - C" />
                        <asp:ListItem Text="DSD-12 - C++" />
                        <asp:ListItem Text="DSD-12 - Java" />
                        <asp:ListItem Text="DSD-12 - SQL" />
                        <asp:ListItem Text="DSD-12 - ASP.NET" />
                        <asp:ListItem Text="DSD-12 v3.0 - PHP" />
                        <asp:ListItem Text="Data Science - Python" />
                        <asp:ListItem Text="MERN STACK - REACT JS" />
                        <asp:ListItem Text="Single Course - Basic 2Month" />
                        <asp:ListItem Text="DCC+AI - AWS Cloud Computing" />
                        <asp:ListItem Text="Cybersecurity Professional - Cybersecurity Advanced" />
                        <asp:ListItem Text="CCNA Training - Routing & Switching" />
                        <asp:ListItem Text="Linux Administration - Advanced Linux" />
                        <asp:ListItem Text="AWS Cloud Associate - AWS Cloud Administration" />
                        <asp:ListItem Text="Azure Cloud Administrator - Azure Cloud Administration" />
                    </asp:DropDownList>

                    <asp:TextBox ID="txtExamDate" runat="server" CssClass="form-control" TextMode="Date" />
                    <asp:TextBox ID="txtExamTime" runat="server" CssClass="form-control" TextMode="Time" />

                    <div class="flex justify-between mt-4">
                        <asp:Button ID="btnAssign" runat="server" Text="✅ Assign Exam" CssClass="btn-primary" OnClick="btnAssign_Click" />
                        <a href="AdminDashboard.aspx" class="btn-secondary">← Back</a>
                    </div>
                </div>
            </main>
        </div>
    </form>
</body>
</html>