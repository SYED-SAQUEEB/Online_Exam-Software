<%@ Page Language="C#" AutoEventWireup="true" CodeFile="StudentViewResults.aspx.cs" Inherits="StudentViewResults" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>My Results - Student Panel</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- SweetAlert2 -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body class="bg-gray-100 font-sans">
    <form id="form1" runat="server" class="p-6">
        <div class="max-w-5xl mx-auto bg-white shadow-lg rounded p-6">
            <h2 class="text-3xl font-bold text-blue-700 mb-6">📊 My Approved Results</h2>

            <asp:GridView ID="gvResults" runat="server" CssClass="w-full table-auto border border-gray-300"
                AutoGenerateColumns="False" GridLines="None" EmptyDataText="No results to show">
                <Columns>
                    <asp:BoundField DataField="ExamTitle" HeaderText="Exam" />
                    <asp:BoundField DataField="Score" HeaderText="Score" />
                    <asp:BoundField DataField="TotalMarks" HeaderText="Total Marks" />
                    <asp:BoundField DataField="ExamDate" HeaderText="Exam Date" DataFormatString="{0:dd-MM-yyyy}" />
                </Columns>
                <HeaderStyle CssClass="bg-blue-600 text-white font-bold" />
                <RowStyle CssClass="border-t border-gray-300" />
            </asp:GridView>

            <!-- 🔙 Back Button -->
            <div class="mt-6">
                <asp:Button ID="btnBack" runat="server" Text="🔙 Back to Dashboard" CssClass="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700" OnClick="btnBack_Click" />
            </div>
        </div>
    </form>
</body>
</html>
