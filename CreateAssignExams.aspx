<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CreateAssignExams.aspx.cs" Inherits="CreateAssignExams" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Create / Assign Exams - Admin</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Inter Font -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        body {
            font-family: 'Inter', sans-serif;
            /* Changed body background to a lighter, more modern shade */
            @apply bg-gray-50 text-gray-800; 
        }

        /* Sidebar specific styles - KEPT AS IS */
        .sidebar-profile-pic {
            @apply w-24 h-24 rounded-full bg-blue-400 flex items-center justify-center text-white text-4xl font-bold mx-auto mb-4 overflow-hidden;
        }
        .sidebar-profile-pic img {
            @apply w-full h-full object-cover;
        }

        /* Form control styling */
        .form-control {
            /* Adjusted background and text color for better contrast with new body background */
            @apply bg-white border border-blue-400 text-gray-800 placeholder-gray-500 p-3 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-all duration-200;
        }

        /* Button styling */
        .btn-green {
            @apply bg-green-500 text-white px-4 py-2 rounded-lg hover:bg-green-600 transition-colors duration-200 ease-in-out transform hover:scale-105;
        }

        .btn-gray {
            @apply bg-gray-500 text-white px-4 py-2 rounded-lg hover:bg-gray-600 transition-colors duration-200 ease-in-out transform hover:scale-105;
        }

        /* GridView styling */
        .grid-header {
            @apply bg-blue-600 text-white;
        }
        .grid-row {
            @apply border-b border-gray-200 hover:bg-gray-100; /* Lighter border and hover for rows */
        }
        .grid-cell {
            @apply p-3 text-left;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="flex flex-col md:flex-row min-h-screen w-full">
            <!-- Sidebar - KEPT AS IS -->
            <aside class="w-full md:w-64 bg-gray-800 text-white p-6 md:p-4 shadow-lg rounded-br-lg rounded-bl-lg md:rounded-bl-none md:rounded-tr-lg md:rounded-br-none flex-shrink-0">
                <div class="mb-8">
                    <div class="sidebar-profile-pic">
                        <!-- Placeholder for profile picture, you can replace with an <img> tag -->
                        <i class="fas fa-user-shield"></i> <!-- Admin icon -->
                    </div>
                    <div class="text-3xl font-bold text-center text-blue-400">
                        ADMIN Panel
                    </div>
                </div>
                <nav>
                    <ul>
                        <li class="mb-4">
                            <a href="AdminDashboard.aspx" class="flex items-center py-3 px-4 rounded-lg hover:bg-gray-700 transition-colors duration-200">
                                <i class="fas fa-tachometer-alt mr-3"></i> Dashboard
                            </a>
                        </li>
                        <li class="mb-4">
                            <a href="#" class="flex items-center py-3 px-4 rounded-lg bg-gray-700 text-blue-300 shadow-md">
                                <i class="fas fa-plus-circle mr-3"></i> Create / Assign Exams
                            </a>
                        </li>
                        <li class="mb-4">
                            <a href="AssignExam.aspx" class="flex items-center py-3 px-4 rounded-lg hover:bg-gray-700 transition-colors duration-200">
                                <i class="fas fa-user-check mr-3"></i> Assign Exam
                            </a>
                        </li>
                        <li class="mb-4">
                            <a href="AdminDashboard.aspx" class="flex items-center py-3 px-4 rounded-lg hover:bg-gray-700 transition-colors duration-200">
                                <i class="fas fa-arrow-left mr-3"></i> Back to Dashboard
                            </a>
                        </li>
                        <li class="mb-4">
                            <a href="#" class="flex items-center py-3 px-4 rounded-lg hover:bg-gray-700 transition-colors duration-200">
                                <i class="fas fa-sign-out-alt mr-3"></i> Logout
                            </a>
                        </li>
                    </ul>
                </nav>
            </aside>

            <!-- Main Content Area -->
            <main class="flex-1 p-6 md:p-8">
                <div class="max-w-4xl mx-auto bg-white p-8 rounded-xl shadow-lg"> <!-- Changed main content background to white -->
                    <h2 class="text-3xl font-bold text-blue-700 mb-6 flex items-center"> <!-- Adjusted text color for contrast -->
                        <i class="fas fa-clipboard-list mr-3"></i> Create / Assign Exams
                    </h2>

                    <!-- Form -->
                    <div class="bg-gray-100 p-6 rounded-lg shadow-inner mb-8"> <!-- Lighter background for the form section -->
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
                            <div>
                                <label for="<%= txtExamTitle.ClientID %>" class="block text-sm font-medium text-gray-700 mb-1">Exam Title</label>
                                <asp:TextBox ID="txtExamTitle" runat="server" placeholder="e.g., C# Advanced" CssClass="form-control" />
                            </div>
                            <div>
                                <label for="<%= txtExamDate.ClientID %>" class="block text-sm font-medium text-gray-700 mb-1">Exam Date</label>
                                <asp:TextBox ID="txtExamDate" runat="server" TextMode="Date" CssClass="form-control" />
                            </div>
                            <div>
                                <label for="<%= txtDuration.ClientID %>" class="block text-sm font-medium text-gray-700 mb-1">Duration (minutes)</label>
                                <asp:TextBox ID="txtDuration" runat="server" TextMode="Number" placeholder="e.g., 60" CssClass="form-control" />
                            </div>
                            <div>
                                <label for="<%= txtTotalMarks.ClientID %>" class="block text-sm font-medium text-gray-700 mb-1">Total Marks</label>
                                <asp:TextBox ID="txtTotalMarks" runat="server" TextMode="Number" placeholder="e.g., 100" CssClass="form-control" />
                            </div>
                        </div>
                        <asp:Button ID="btnCreate" runat="server" Text="➕ Create Exam"
                            CssClass="btn-green w-full py-3 text-lg"
                            OnClick="btnCreate_Click" />
                    </div>

                    <!-- Exam List -->
                    <h3 class="text-2xl font-bold text-gray-800 mb-4 border-b border-gray-300 pb-2 flex items-center"> <!-- Adjusted text and border color -->
                        <i class="fas fa-list-alt mr-2"></i> Existing Exams
                    </h3>
                    <asp:GridView ID="GridViewExams" runat="server" AutoGenerateColumns="False"
    CssClass="min-w-full rounded-lg overflow-hidden shadow-lg"
    HeaderStyle-CssClass="grid-header"
    RowStyle-CssClass="grid-row"
    CellPadding="10"
    GridLines="None">
    <Columns>
        <asp:BoundField DataField="ExamID" HeaderText="ID" ItemStyle-CssClass="grid-cell" />
        <asp:BoundField DataField="ExamTitle" HeaderText="Title" ItemStyle-CssClass="grid-cell" />
        <asp:BoundField DataField="ExamDate" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" ItemStyle-CssClass="grid-cell" />
        <asp:BoundField DataField="DurationMinutes" HeaderText="Duration (min)" ItemStyle-CssClass="grid-cell" />
        <asp:BoundField DataField="TotalMarks" HeaderText="Total Marks" ItemStyle-CssClass="grid-cell" />
    </Columns>
    <HeaderStyle CssClass="grid-header" />
    <RowStyle CssClass="grid-row" />
    <AlternatingRowStyle CssClass="bg-gray-800" />
</asp:GridView>


                    <!-- Back Button (retained for consistency, though sidebar also has one) -->
                    <div class="mt-8 text-center">
                        <asp:Button ID="btnBack" runat="server" Text="🔙 Back to Dashboard"
                            CssClass="btn-gray py-3 px-6 text-lg"
                            OnClick="btnBack_Click" />
                    </div>
                </div>
            </main>
        </div>
    </form>
</body>
</html>
