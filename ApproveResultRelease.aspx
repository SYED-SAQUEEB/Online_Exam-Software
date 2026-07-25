<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ApproveResultRelease.aspx.cs" Inherits="ApproveResultRelease" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Approve Result Release - Admin</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 p-6">
    <form id="form1" runat="server">
        <div class="max-w-6xl mx-auto">
            <h2 class="text-3xl font-bold text-blue-700 mb-6">📊 Approve Result Release</h2>

            <asp:GridView ID="GridViewResults" runat="server" AutoGenerateColumns="False"
                CssClass="min-w-full bg-white rounded-lg overflow-hidden shadow"
                HeaderStyle-CssClass="bg-blue-600 text-white"
                RowStyle-CssClass="border-b hover:bg-gray-50"
                OnRowCommand="GridViewResults_RowCommand">
                <Columns>
                    <asp:BoundField DataField="ResultID" HeaderText="Result ID" />
                    <asp:BoundField DataField="StudentName" HeaderText="Student Name" />
                    <asp:BoundField DataField="ExamName" HeaderText="Exam" />
                    <asp:BoundField DataField="Score" HeaderText="Score" />
                    <asp:BoundField DataField="ResultStatus" HeaderText="Status" />
                    <asp:ButtonField ButtonType="Button" CommandName="Approve" Text="✅ Approve"
                        ControlStyle-CssClass="bg-green-500 text-white px-3 py-1 rounded" />
                    <asp:ButtonField ButtonType="Button" CommandName="Reject" Text="❌ Reject"
                        ControlStyle-CssClass="bg-red-500 text-white px-3 py-1 rounded" />
                </Columns>
            </asp:GridView>
        </div>

               

        <div class="max-w-6xl mx-auto mt-6">
            <asp:Button ID="btnBack" runat="server" Text="🔙 Back to Dashboard"
                CssClass="bg-gray-600 text-white px-4 py-2 rounded hover:bg-gray-700"
                OnClick="btnBack_Click" />
        </div>

    </form>
</body>
</html>
