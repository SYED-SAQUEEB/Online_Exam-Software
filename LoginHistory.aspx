<%@ Page Language="C#" AutoEventWireup="true" CodeFile="LoginHistory.aspx.cs" Inherits="LoginHistory" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <title>Login History</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet" />
    <style>
        :root {
            --primary-blue: #2563eb;
            --dark-blue: #1e40af;
            --red-button: #ef4444;
            --red-button-hover: #dc2626;
            --light-gray-bg: #f9fafb;
            --border-gray: #d1d5db;
            --table-header-bg: #2563eb;
            --table-row-hover: #f3f4f6;
            --status-failed-bg: #fef2f2;
            --status-failed-text: #b91c1c;
        }
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f0f2f5;
            background-image: url("data:image/svg+xml,%3Csvg width='60' height='60' ...");
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem 1rem;
        }
        .container-wrapper {
            background-color: #ffffff;
            border-radius: 1.5rem;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
            padding: 2.5rem;
            max-width: 1000px;
            width: 100%;
        }
        .page-title {
            text-align: center;
            color: var(--dark-blue);
            text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.15);
            margin-bottom: 2.5rem;
            font-size: 2.5rem;
            font-weight: 700;
        }
        .back-button, .search-button {
            padding: 0.85rem 1.75rem;
            border-radius: 0.75rem;
            font-weight: 600;
            cursor: pointer;
        }
        .back-button {
            background-color: var(--red-button);
            color: white;
        }
        .back-button:hover {
            background-color: var(--red-button-hover);
        }
        .search-input {
            width: 100%;
            padding: 0.85rem 1.25rem;
            border: 1px solid var(--border-gray);
            border-radius: 0.75rem;
            background-color: var(--light-gray-bg);
        }
        .search-button {
            background-color: var(--primary-blue);
            color: white;
        }
        .table-header th {
            background-color: var(--table-header-bg);
            color: white;
            padding: 1rem;
            text-transform: uppercase;
        }
        .status-badge {
            display: inline-block;
            padding: 0.3rem 0.75rem;
            border-radius: 9999px;
            font-weight: 600;
            font-size: 0.8rem;
            text-transform: capitalize;
        }
        .status-successful {
            background-color: #d1fae5;
            color: #065f46;
        }
        .status-failed {
            background-color: var(--status-failed-bg);
            color: var(--status-failed-text);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container-wrapper">
            <!-- 🧭 Header & Back -->
            <div class="flex flex-col sm:flex-row justify-between items-center mb-8">
                <h1 class="page-title">Login History</h1>
                <asp:Button ID="btnBack" runat="server" Text="← Back to Dashboard" CssClass="back-button" OnClick="btnBack_Click" />
            </div>

            <!-- 🔍 Search -->
            <div class="flex flex-col sm:flex-row gap-4 mb-8">
                <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input" placeholder="Search by username..."></asp:TextBox>
                <asp:Button ID="btnSearch" runat="server" Text="🔍 Search" CssClass="search-button" OnClick="btnSearch_Click" />
            </div>

            <!-- 📋 Login Table -->
            <div class="table-container">
                <asp:GridView ID="GridViewLoginHistory" runat="server" AutoGenerateColumns="False" CssClass="min-w-full border"
                    GridLines="None" HeaderStyle-CssClass="table-header bg-blue-600 text-white text-left text-sm uppercase" 
                    RowStyle-CssClass="table-row text-sm text-gray-700 bg-white" 
                    AlternatingRowStyle-CssClass="bg-gray-50 text-gray-700">
                    <Columns>
                        <asp:BoundField DataField="Username" HeaderText="Username" />
                        <asp:BoundField DataField="Role" HeaderText="Role" />
                        <asp:BoundField DataField="IPAddress" HeaderText="IP Address" />
                        <asp:BoundField DataField="LoginTime" HeaderText="Login Time" DataFormatString="{0:dd MMM yyyy hh:mm tt}" />
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='<%# Eval("Status").ToString() == "Failed" ? "status-badge status-failed" : "status-badge status-successful" %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>
