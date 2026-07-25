<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ApproveExamRequests.aspx.cs" Inherits="ApproveExamRequests" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Approve Exam Requests</title>
    <!-- Tailwind CSS CDN for modern styling -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Google Fonts: Inter for clean typography -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="icon" href="admin-profile.png"> <%-- Assuming admin-profile.png is also relevant here --%>
    <style>
        /* Custom styles to ensure smooth transitions and consistent font */
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #F0F4F8, #E0E7FF); /* Very light blue-gray to light indigo */
        }
        /* Custom gradient for the sidebar - now a lighter, cleaner look */
        .sidebar-bg {
            background: linear-gradient(to bottom, #FFFFFF, #F8FAFC); /* White to very light gray */
            border-right: 1px solid #E2E8F0; /* Subtle border for separation */
        }
        /* Custom styles for button hover effect with subtle 2D/3D pop */
        .button-hover-effect:hover {
            transform: translateY(-2px) scale(1.07); /* Lift and slight scale */
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1); /* Subtle shadow on hover */
        }

        /* Keyframe for a subtle entrance animation */
        @keyframes fadeInSlideUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        .animate-entrance {
            animation: fadeInSlideUp 0.6s ease-out forwards;
        }
        /* Delay for sequential animation */
        .animate-entrance-delay-1 { animation-delay: 0.1s; }
        .animate-entrance-delay-2 { animation-delay: 0.2s; }
        .animate-entrance-delay-3 { animation-delay: 0.3s; }
        .animate-entrance-delay-4 { animation-delay: 0.4s; }
        .animate-entrance-delay-5 { animation-delay: 0.5s; }
        .animate-entrance-delay-6 { animation-delay: 0.6s; }
        .animate-entrance-delay-7 { animation-delay: 0.7s; }
        .animate-entrance-delay-8 { animation-delay: 0.8s; }
        .animate-entrance-delay-9 { animation-delay: 0.9s; }

        /* Responsive adjustments for sidebar on smaller screens */
        @media (max-width: 768px) {
            .sidebar {
                width: 100%;
                min-height: auto;
                border-right: none;
                border-bottom: 1px solid #E2E8F0;
                flex-direction: row; /* Make sidebar horizontal */
                justify-content: space-around;
                padding: 1rem;
            }
            .sidebar .profile-section {
                display: none; /* Hide profile section on small screens */
            }
            .sidebar nav {
                display: flex;
                flex-wrap: wrap;
                justify-center;
                gap: 0.5rem; /* Smaller gap for horizontal buttons */
                margin-top: 0;
                padding: 0;
            }
            .sidebar nav button {
                width: auto; /* Allow buttons to size content */
                flex-grow: 1; /* Distribute space */
                text-align: center;
                font-size: 0.875rem; /* Smaller font for buttons */
                padding: 0.75rem 1rem;
            }
            .sidebar .logout-section {
                display: none; /* Hide logout on small screens, can be moved to a top bar if needed */
            }
            .main-content {
                padding: 1rem; /* Reduce padding on main content */
            }
        }

        /* GridView Specific Styles */
        .gridview-header th {
            background-color: #4F46E5; /* Indigo-600 */
            color: white;
            padding: 1rem 1.5rem;
            text-align: left;
            font-weight: 600;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            border-bottom: 2px solid #3730A3; /* Darker indigo */
        }
        .gridview-row td {
            padding: 1rem 1.5rem;
            border-bottom: 1px solid #E2E8F0; /* Light gray border */
            color: #4A5568; /* Gray-700 */
        }
        .gridview-row:nth-child(even) {
            background-color: #F7FAFC; /* Lightest gray for zebra striping */
        }
        .gridview-row:hover {
            background-color: #EBF8FF; /* Light blue on hover */
            transition: background-color 0.2s ease-in-out;
        }
        .gridview-actions-cell {
            white-space: nowrap; /* Prevent buttons from wrapping */
        }
    </style>
</head>
<body class="min-h-screen">
    <form id="form1" runat="server">
        <div class="flex flex-col md:flex-row min-h-screen">
            <!-- Sidebar -->
            <div class="w-full md:w-64 sidebar-bg text-gray-800 flex flex-col justify-between shadow-xl rounded-b-xl md:rounded-r-xl md:rounded-bl-none sidebar">
                <div>
                    <div class="p-6 text-center border-b border-gray-200 pb-8 animate-entrance profile-section">
                        <img src="admin-profile.png" alt="Admin Profile" class="w-24 h-24 mx-auto rounded-full border-4 border-indigo-400 shadow-lg object-cover">
                        <h2 class="text-2xl mt-4 font-extrabold text-gray-900">Welcome, <asp:Label ID="lblAdminName" runat="server" CssClass="text-indigo-600" /></h2>
                        <p class="text-sm text-gray-600 mt-1">Exam Control Panel</p>
                    </div>
                    <nav class="mt-6 space-y-3 px-4">
                        <asp:Button ID="btnApproveStudents" runat="server" Text="🧑‍🎓 Approve Student Regs" 
                            CssClass="w-full text-left px-5 py-3 text-base font-medium rounded-lg bg-blue-50 hover:bg-blue-100 text-blue-800 transition-all duration-300 transform button-hover-effect shadow-sm animate-entrance animate-entrance-delay-1" 
                            />
                        <asp:Button ID="btnApproveExams" runat="server" Text="📝 Approve Exam Requests" 
                            CssClass="w-full text-left px-5 py-3 text-base font-medium rounded-lg bg-blue-50 hover:bg-blue-100 text-blue-800 transition-all duration-300 transform button-hover-effect shadow-sm animate-entrance animate-entrance-delay-2" 
                             />
                        <asp:Button ID="btnResultRelease" runat="server" Text="📈 Approve Result Release" 
                            CssClass="w-full text-left px-5 py-3 text-base font-medium rounded-lg bg-blue-50 hover:bg-blue-100 text-blue-800 transition-all duration-300 transform button-hover-effect shadow-sm animate-entrance animate-entrance-delay-3" 
                             />
                        <asp:Button ID="btnAssignExams" runat="server" Text="✨ Create/Assign Exams" 
                            CssClass="w-fSull text-left px-5 py-3 text-base font-medium rounded-lg bg-blue-50 hover:bg-blue-100 text-blue-800 transition-all duration-300 transform button-hover-effect shadow-sm animate-entrance animate-entrance-delay-4" 
                             />
                        <asp:Button ID="btnQuestions" runat="server" Text="❓ Add/Edit Questions" 
                            CssClass="w-full text-left px-5 py-3 text-base font-medium rounded-lg bg-blue-50 hover:bg-blue-100 text-blue-800 transition-all duration-300 transform button-hover-effect shadow-sm animate-entrance animate-entrance-delay-5" 
                            />
                        <asp:Button ID="btnResults" runat="server" Text="🏆 View All Results" 
                            CssClass="w-full text-left px-5 py-3 text-base font-medium rounded-lg bg-blue-50 hover:bg-blue-100 text-blue-800 transition-all duration-300 transform button-hover-effect shadow-sm animate-entrance animate-entrance-delay-6" 
                            />
                        <asp:Button ID="btnViolations" runat="server" Text="🚨 Proctoring Violations" 
                            CssClass="w-full text-left px-5 py-3 text-base font-medium rounded-lg bg-blue-50 hover:bg-blue-100 text-blue-800 transition-all duration-300 transform button-hover-effect shadow-sm animate-entrance animate-entrance-delay-7" 
                             />
                        <asp:Button ID="btnLoginHistory" runat="server" Text="🕰️ Login History" 
                            CssClass="w-full text-left px-5 py-3 text-base font-medium rounded-lg bg-blue-50 hover:bg-blue-100 text-blue-800 transition-all duration-300 transform button-hover-effect shadow-sm animate-entrance animate-entrance-delay-8" 
                            />
                    </nav>
                </div>
                <div class="p-6 animate-entrance animate-entrance-delay-9 logout-section">
                    <asp:Button ID="btnLogout" runat="server" Text="🚪 Logout" 
                        CssClass="w-full bg-red-600 hover:bg-red-700 text-white font-semibold py-3 rounded-lg shadow-md transition-all duration-300 transform hover:scale-105 text-lg" 
                       />
                </div>
            </div>

            <!-- Main Content -->
            <div class="flex-1 p-6 md:p-10 main-content">
                <div class="bg-white rounded-xl shadow-lg p-8 mb-8 animate-entrance">
                    <h1 class="text-4xl font-extrabold text-gray-900 mb-4 tracking-tight">📝 Approve Exam Requests</h1>
                    <p class="text-lg text-gray-600">Review and manage student requests for exams.</p>
                </div>
                
                <div class="animate-entrance animate-entrance-delay-1">
                    <asp:GridView ID="GridViewRequests" runat="server" AutoGenerateColumns="False" 
                        CssClass="w-full bg-white shadow-lg rounded-xl overflow-hidden"
                        OnRowCommand="GridViewRequests_RowCommand"
                        HeaderStyle-CssClass="gridview-header"
                        RowStyle-CssClass="gridview-row"
                        AlternatingRowStyle-CssClass="gridview-row"
                        CellPadding="0" CellSpacing="0">
                        <Columns>
                            <asp:BoundField DataField="RequestID" HeaderText="Request ID" />
                            <asp:BoundField DataField="StudentName" HeaderText="Student Name" />
                            <asp:BoundField DataField="SubCourse" HeaderText="SubCourse" />
                            <asp:BoundField DataField="ExamDate" HeaderText="Exam Date" DataFormatString="{0:yyyy-MM-dd}" />

                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <div class="flex space-x-2 gridview-actions-cell">
                                        <asp:Button runat="server" Text="✅ Approve" CommandName="Approve" CommandArgument="<%# Container.DataItemIndex %>" 
                                            CssClass="bg-green-600 hover:bg-green-700 text-white px-4 py-2 rounded-lg font-semibold transition-all duration-200 transform hover:scale-105 shadow-sm" />
                                        <asp:Button runat="server" Text="❌ Reject" CommandName="Reject" CommandArgument="<%# Container.DataItemIndex %>" 
                                            CssClass="bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg font-semibold transition-all duration-200 transform hover:scale-105 shadow-sm" />
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <HeaderStyle CssClass="gridview-header" />
                        <RowStyle CssClass="gridview-row" />
                        <AlternatingRowStyle CssClass="gridview-row" />
                    </asp:GridView>
                </div>

                <div class="mt-10 text-center animate-entrance animate-entrance-delay-2">
                    <asp:Button ID="btnBack" runat="server" Text="🔙 Back to Dashboard" 
                        CssClass="bg-indigo-600 hover:bg-indigo-700 text-white px-8 py-3 rounded-lg font-semibold shadow-md transition-all duration-300 transform hover:scale-105 text-lg" 
                        OnClick="btnBack_Click" />
                </div>

                <div class="mt-16 text-md text-gray-500 text-center animate-entrance animate-entrance-delay-3">
                    <p>&copy; 2025 AIT Exam Portal | Admin Panel</p>
                    <p class="text-xs mt-1">Designed with precision and care.</p>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
