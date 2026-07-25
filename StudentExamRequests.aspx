<%@ Page Language="C#" AutoEventWireup="true" CodeFile="StudentExamRequests.aspx.cs" Inherits="StudentExamRequests" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>My Exam Requests - AIT Exam Portal</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 font-sans">
    <form id="form1" runat="server" class="p-8">
        <h2 class="text-3xl font-bold mb-6 text-center text-blue-700">📄 My Exam Requests</h2>
        <asp:GridView ID="gvRequests" runat="server" CssClass="min-w-full bg-white rounded shadow-md text-center"
            AutoGenerateColumns="False" HeaderStyle-CssClass="bg-blue-600 text-white font-bold" RowStyle-CssClass="border-b">
            <Columns>
                <asp:BoundField DataField="StudentName" HeaderText="Name" />
                <asp:BoundField DataField="RollNo" HeaderText="Roll No" />
                <asp:BoundField DataField="MainCourse" HeaderText="Course" />
                <asp:BoundField DataField="ExamDate" HeaderText="Exam Date" DataFormatString="{0:dd MMM yyyy}" />
                <asp:BoundField DataField="ExamTime" HeaderText="Time" />
                <asp:BoundField DataField="Status" HeaderText="Status" />
            </Columns>
        </asp:GridView>
        <asp:Button ID="btnBack" runat="server" Text="⬅️ Back to Dashboard"
    CssClass="bg-blue-600 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded mb-4"
    OnClick="btnBack_Click" />

    </form>
</body>
</html>
