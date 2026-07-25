<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AddEditQuestions.aspx.cs" Inherits="AddEditQuestions" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Add / Edit Questions</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 font-sans min-h-screen">
    <form id="form1" runat="server">
        <div class="max-w-6xl mx-auto p-6">
            <h2 class="text-3xl font-bold text-blue-800 mb-6 text-center">🧠 Add / Edit Exam Questions</h2>

            <!-- Exam Dropdown -->
            <div class="mb-6">
                <label for="ddlExams" class="block mb-2 text-lg font-semibold text-gray-700">Select Exam</label>
                <asp:DropDownList ID="ddlExams" runat="server" CssClass="w-full p-3 border rounded bg-white shadow" AutoPostBack="true" OnSelectedIndexChanged="ddlExams_SelectedIndexChanged" />
            </div>

            <!-- Question Input Form -->
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <asp:TextBox ID="txtQuestionText" runat="server" CssClass="col-span-2 p-3 border rounded bg-white shadow" placeholder="Enter Question..." TextMode="MultiLine" Rows="3" />
                <asp:TextBox ID="txtOptionA" runat="server" CssClass="p-3 border rounded bg-white shadow" placeholder="Option A" />
                <asp:TextBox ID="txtOptionB" runat="server" CssClass="p-3 border rounded bg-white shadow" placeholder="Option B" />
                <asp:TextBox ID="txtOptionC" runat="server" CssClass="p-3 border rounded bg-white shadow" placeholder="Option C" />
                <asp:TextBox ID="txtOptionD" runat="server" CssClass="p-3 border rounded bg-white shadow" placeholder="Option D" />
                <asp:TextBox ID="txtCorrectAnswer" runat="server" CssClass="p-3 border rounded bg-white shadow" placeholder="Correct Answer (A/B/C/D)" />
            </div>

            <div class="mt-6">
                <asp:Button ID="btnAddQuestion" runat="server" Text="➕ Add Question"
                    CssClass="bg-green-600 hover:bg-green-700 text-white px-6 py-3 rounded font-semibold shadow"
                    OnClick="btnAddQuestion_Click" />
            </div>

            <!-- Questions GridView -->
            <div class="mt-10 bg-white rounded shadow overflow-hidden">
                <asp:GridView ID="GridViewQuestions" runat="server" AutoGenerateColumns="False" CssClass="w-full text-sm text-gray-700" OnRowDeleting="GridViewQuestions_RowDeleting" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="QuestionText" HeaderText="Question" />
                        <asp:BoundField DataField="OptionA" HeaderText="A" />
                        <asp:BoundField DataField="OptionB" HeaderText="B" />
                        <asp:BoundField DataField="OptionC" HeaderText="C" />
                        <asp:BoundField DataField="OptionD" HeaderText="D" />
                        <asp:BoundField DataField="CorrectAnswer" HeaderText="Correct" />
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CssClass="text-red-600 hover:text-red-800 font-semibold"
                                    OnClientClick="return confirm('Are you sure to delete this question?');">
                                    ❌ Delete
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>

            <!-- Back Button -->
            <div class="mt-8 text-center">
                <asp:Button ID="btnBack" runat="server" Text="🔙 Back to Dashboard"
                    CssClass="bg-gray-600 hover:bg-gray-700 text-white px-6 py-3 rounded font-semibold shadow"
                    OnClick="btnBack_Click" />
            </div>
        </div>
    </form>
</body>
</html>
