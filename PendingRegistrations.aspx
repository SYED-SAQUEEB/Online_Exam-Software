<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PendingRegistrations.aspx.cs" Inherits="PendingRegistrations" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pending Registrations</title>
    <!-- Tailwind CSS CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        /* Custom styles to override or extend Tailwind if needed */
        body {
            font-family: 'Inter', sans-serif; /* Using Inter font as per instructions */
            @apply bg-gray-100; /* Tailwind equivalent for background: #f8f9fa; */
        }

        /* Original .btn styles converted to Tailwind equivalent where possible,
           but keeping original if more specific or for ASP.NET control rendering */
        .btn {
            @apply bg-blue-600 text-white px-4 py-2 rounded-md cursor-pointer transition-colors duration-200 ease-in-out;
        }

        .btn:hover {
            @apply bg-blue-700;
        }

        .back-btn {
            @apply bg-gray-500;
        }

        .back-btn:hover {
            @apply bg-gray-600;
        }

        /* Grid styles for ASP.NET GridView */
        .grid {
            @apply w-full border-collapse;
        }

        .grid th, .grid td {
            @apply p-2 text-center border border-gray-300;
        }

        .grid th {
            @apply bg-blue-600 text-white;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="flex flex-col md:flex-row min-h-screen">
            <!-- Sidebar -->
            <aside class="w-full md:w-64 bg-gray-800 text-white p-6 md:p-4 shadow-lg rounded-br-lg rounded-bl-lg md:rounded-bl-none md:rounded-tr-lg md:rounded-br-none">
                <div class="mb-8 text-2xl font-semibold text-center md:text-left">
                    Admin Panel
                </div>
                <nav>
                    <ul>
                        <li class="mb-4">
                            <a href="#" class="block py-2 px-4 rounded-md hover:bg-gray-700 transition-colors duration-200">Dashboard</a>
                        </li>
                        <li class="mb-4">
                            <a href="#" class="block py-2 px-4 rounded-md bg-gray-700 hover:bg-gray-700 transition-colors duration-200">Pending Registrations</a>
                        </li>
                        <li class="mb-4">
                            <a href="#" class="block py-2 px-4 rounded-md hover:bg-gray-700 transition-colors duration-200">Manage Users</a>
                        </li>
                        <li class="mb-4">
                            <a href="#" class="block py-2 px-4 rounded-md hover:bg-gray-700 transition-colors duration-200">Reports</a>
                        </li>
                        <li class="mb-4">
                            <a href="#" class="block py-2 px-4 rounded-md hover:bg-gray-700 transition-colors duration-200">Settings</a>
                        </li>
                    </ul>
                </nav>
            </aside>

            <!-- Main Content Area -->
            <main class="flex-1 p-6 md:p-8">
                <div class="container mx-auto bg-white p-8 rounded-lg shadow-xl max-w-4xl">
                    <h2 class="text-3xl font-bold text-center mb-6 text-gray-800">Pending Student Registrations</h2>

                    <asp:GridView ID="gvPending" runat="server" AutoGenerateColumns="False"
                        DataKeyNames="ID" CssClass="grid" OnRowCommand="gvPending_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="ID" HeaderText="ID" />
                            <asp:BoundField DataField="Name" HeaderText="Name" />
                            <asp:BoundField DataField="EnrollNo" HeaderText="Enrollment No" />
                            <asp:BoundField DataField="Email" HeaderText="Email" />
                            <asp:BoundField DataField="Course" HeaderText="Course" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:Button runat="server" Text="Approve" CssClass="btn bg-green-500 hover:bg-green-600" CommandName="Approve"
                                        CommandArgument="<%# Container.DataItemIndex %>" />
                                    <asp:Button runat="server" Text="Reject" CssClass="btn bg-red-500 hover:bg-red-600" CommandName="Reject"
                                        CommandArgument="<%# Container.DataItemIndex %>" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>

                    <div class="mt-8 text-center">
                        <asp:Button ID="btnBack" runat="server" Text="← Back to Dashboard"
                            PostBackUrl="~/AdminDashboard.aspx" CssClass="btn back-btn" />
                    </div>
                </div>
            </main>
        </div>
    </form>
</body>
</html>
