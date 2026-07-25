<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AdminDashboard.aspx.cs" Inherits="AdminDashboard" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AIT Admin Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-bg: #F8F9FA;
            --secondary-bg: #1A202C;
            --card-bg: #FFFFFF;
            --text-color: #2D3748;
            --light-text-color: #E2E8F0;
            --accent-color: #4299E1;
            --accent-hover: #3182CE;
            --title-color: #2C5282;
            --shadow-light: rgba(0, 0, 0, 0.05);
            --shadow-medium: rgba(0, 0, 0, 0.1);
            --border-color: rgba(0, 0, 0, 0.08);
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--primary-bg);
            color: var(--text-color);
            min-height: 100vh;
            display: flex;
            overflow-x: hidden;
            height: 100vh;
        }

        .bg-secondary-custom { background-color: var(--secondary-bg); }
        .text-light-custom { color: var(--light-text-color); }
        .bg-accent-custom { background-color: var(--accent-color); }
        .hover-bg-accent-custom:hover { background-color: var(--accent-hover); }
        .text-title-custom { color: var(--title-color); }

        .sidebar {
            box-shadow: 2px 0 15px var(--shadow-medium);
            border-radius: 0 15px 15px 0;
            position: sticky;
            top: 0;
            height: 100vh;
            overflow-y: auto;
        }

        .card {
            border: 1px solid var(--border-color);
            box-shadow: 0 4px 12px var(--shadow-light);
        }

        @media (max-width: 768px) {
            .sidebar {
                width: 100%;
                height: auto;
                position: relative;
                border-radius: 0;
                box-shadow: none;
                padding-bottom: 20px;
            }
            .main-content {
                padding: 20px;
            }
            .wrapper {
                flex-direction: column;
            }
        }
    </style>
</head>
<body class="flex">
    <form id="form1" runat="server" class="flex flex-1 w-full">
        <nav class="sidebar w-64 bg-secondary-custom p-6 flex flex-col items-center">
            <div class="panel-title text-2xl font-bold text-light-custom mb-8 uppercase text-center">
                ADMIN PANEL
            </div>
            <div class="admin-profile flex flex-col items-center mb-8">
                <img src="https://placehold.co/80x80/4299E1/FFFFFF?text=AD" alt="Admin Profile" class="w-20 h-20 rounded-full mb-3 border-2 border-accent-custom object-cover" />
                <asp:Label ID="lblAdminName" runat="server" CssClass="text-light-custom font-semibold text-lg"></asp:Label>
                <span class="text-gray-400 text-sm">Administrator</span>
            </div>

            <div class="flex flex-col w-full space-y-2">
                <asp:Button runat="server" CssClass="text-light-custom py-3 px-4 rounded-lg transition-all duration-200 ease-in-out flex items-center hover:bg-accent-custom hover:text-white transform hover:translate-x-1" Text="Create & Assign Exams" OnClick="Unnamed1_Click" />
                <asp:Button runat="server" CssClass="text-light-custom py-3 px-4 rounded-lg transition-all duration-200 ease-in-out flex items-center hover:bg-accent-custom hover:text-white transform hover:translate-x-1" Text="Assign Exam" OnClick="Unnamed2_Click" />
                <asp:Button runat="server" CssClass="text-light-custom py-3 px-4 rounded-lg transition-all duration-200 ease-in-out flex items-center hover:bg-accent-custom hover:text-white transform hover:translate-x-1" Text="Edit Questions" OnClick="Unnamed3_Click" />
                <asp:Button runat="server" CssClass="text-light-custom py-3 px-4 rounded-lg transition-all duration-200 ease-in-out flex items-center hover:bg-accent-custom hover:text-white transform hover:translate-x-1" Text="Approve Result Release" OnClick="Unnamed4_Click" />
                <asp:Button runat="server" CssClass="text-light-custom py-3 px-4 rounded-lg transition-all duration-200 ease-in-out flex items-center hover:bg-accent-custom hover:text-white transform hover:translate-x-1" Text="Approve Exam Requests" OnClick="Unnamed5_Click" />
                <asp:Button runat="server" CssClass="text-light-custom py-3 px-4 rounded-lg transition-all duration-200 ease-in-out flex items-center hover:bg-accent-custom hover:text-white transform hover:translate-x-1" Text="Login History" OnClick="Unnamed6_Click" />
                <asp:Button runat="server" CssClass="text-light-custom py-3 px-4 rounded-lg transition-all duration-200 ease-in-out flex items-center hover:bg-accent-custom hover:text-white transform hover:translate-x-1" Text="Proctoring Violations" OnClick="Unnamed7_Click" />
                <asp:Button runat="server" CssClass="text-light-custom py-3 px-4 rounded-lg transition-all duration-200 ease-in-out flex items-center hover:bg-accent-custom hover:text-white transform hover:translate-x-1" Text="Pending Registrations" OnClick="Unnamed8_Click" />
                <asp:Button ID="btnLogout" runat="server" CssClass="text-red-400 py-3 px-4 rounded-lg transition-all duration-200 ease-in-out flex items-center hover:bg-red-700 hover:text-white mt-auto transform hover:translate-x-1" Text="Logout" OnClick="btnLogout_Click1" />
            </div>
        </nav>

        <div class="main-content flex-1 p-10 md:p-12 lg:p-16">
            <h1 class="dashboard-title text-4xl font-extrabold text-title-custom mb-8">Admin Dashboard</h1>

            <section class="mb-12">
                <h2 class="text-2xl font-bold text-gray-800 mb-6">Overview</h2>
                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                    <div class="card bg-white p-6 rounded-xl text-center">
                        <div class="card-title text-xl font-bold text-gray-700 mb-2">Total Approved Students</div>
                        <asp:Label ID="lblTotalStudents" runat="server" CssClass="text-5xl font-extrabold text-accent-custom mt-3"></asp:Label>
                        <p class="text-gray-500 text-sm mt-2">As of today</p>
                    </div>
                    <div class="card bg-white p-6 rounded-xl text-center">
                        <div class="card-title text-xl font-bold text-gray-700 mb-2">Total Exams Conducted</div>
                        <asp:Label ID="lblTotalExams" runat="server" CssClass="text-5xl font-extrabold text-green-600 mt-3"></asp:Label>
                        <p class="text-gray-500 text-sm mt-2">In the last year</p>
                    </div>
                    <div class="card bg-white p-6 rounded-xl text-center">
                        <div class="card-title text-xl font-bold text-gray-700 mb-2">Pending Approvals</div>
                        <asp:Label ID="lblPendingRequests" runat="server" CssClass="text-5xl font-extrabold text-red-500 mt-3"></asp:Label>
                        <p class="text-gray-500 text-sm mt-2">Action required</p>
                    </div>
                </div>
            </section>

                        <section class="mb-12">
                <h2 class="text-2xl font-bold text-gray-800 mb-6">Upcoming Exams</h2>
                <div class="bg-white p-6 rounded-xl shadow-md">
                    <ul class="list-disc list-inside text-gray-700 space-y-2">
                        <li><span class="font-semibold">Data Structures</span> - Scheduled on <span class="text-gray-500">15th July, 2025</span></li>
                        <li><span class="font-semibold">Operating Systems</span> - Scheduled on <span class="text-gray-500">17th July, 2025</span></li>
                        <li><span class="font-semibold">Networking Basics</span> - Scheduled on <span class="text-gray-500">20th July, 2025</span></li>
                        <li><span class="font-semibold">Web Development</span> - Scheduled on <span class="text-gray-500">25th July, 2025</span></li>
                    </ul>
                </div>
            </section>

            <footer class="text-center text-gray-500 text-sm mt-10 p-4 border-t border-gray-200">
                &copy; <%= DateTime.Now.Year %> AIT Academy of Information Technologies. All Rights Reserved.
            </footer>
        </div>
    </form>
</body>
</html>
