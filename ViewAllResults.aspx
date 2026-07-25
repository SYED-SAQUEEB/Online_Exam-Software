<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ViewAllResults.aspx.cs" Inherits="ViewAllResults" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>All Student Results</title>
    <meta charset="UTF-8" />
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 p-6">
    <form id="form1" runat="server">
        <div class="max-w-6xl mx-auto">
            <h2 class="text-3xl font-bold text-blue-700 mb-6">📊 View All Results</h2>

            <!-- Filter by Exam -->
            <div class="mb-4">
                <label class="block mb-1 font-semibold">Filter by Exam:</label>
                <asp:DropDownList ID="ddlExams" runat="server" CssClass="w-full p-2 border rounded"
                    AutoPostBack="true" OnSelectedIndexChanged="ddlExams_SelectedIndexChanged" />
            </div>

            <!-- Results Grid -->
            <asp:GridView ID="GridViewResults" runat="server" AutoGenerateColumns="False"
                CssClass="w-full bg-white rounded shadow"
                HeaderStyle-CssClass="bg-blue-600 text-white"
                RowStyle-CssClass="border-b hover:bg-gray-50">
                <Columns>
                    <asp:BoundField DataField="StudentName" HeaderText="Student" />
                    <asp:BoundField DataField="ExamTitle" HeaderText="Exam" />
                    <asp:BoundField DataField="Score" HeaderText="Score" />
                    <asp:BoundField DataField="TotalMarks" HeaderText="Out Of" />
                    <asp:BoundField DataField="Status" HeaderText="Result" />
                    <asp:BoundField DataField="ExamDate" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" />
                </Columns>
            </asp:GridView>

            <!-- Back Button -->
            <div class="mt-6">
                <asp:Button ID="btnBack" runat="server" Text="🔙 Back to Dashboard"
                    CssClass="bg-gray-700 text-white px-4 py-2 rounded hover:bg-gray-800"
                    OnClick="btnBack_Click" />
            </div>
        </div>
    </form>
</body>
</html>
