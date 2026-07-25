<%@ Page Language="C#" AutoEventWireup="true" CodeFile="EditQuestions.aspx.cs" Inherits="EditQuestions" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Edit Questions</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 p-6">
    <form id="form1" runat="server">
        <div class="max-w-7xl mx-auto">
            <h2 class="text-3xl font-bold text-blue-700 mb-6">🧠 Edit / Delete Questions</h2>

            <!-- Dropdown to select exam -->
            <div class="mb-4">
                <label class="block mb-1 font-semibold">Select Exam:</label>
                <asp:DropDownList ID="ddlExams" runat="server" CssClass="w-full p-2 border rounded"
                    AutoPostBack="true" OnSelectedIndexChanged="ddlExams_SelectedIndexChanged" />
            </div>

            <!-- Questions Grid -->
            <asp:GridView ID="GridViewQuestions" runat="server" AutoGenerateColumns="False" 
                CssClass="w-full bg-white rounded shadow"
                HeaderStyle-CssClass="bg-blue-600 text-white font-semibold"
                RowStyle-CssClass="border-b hover:bg-gray-50"
                DataKeyNames="QuestionID"
                OnRowEditing="GridViewQuestions_RowEditing"
                OnRowCancelingEdit="GridViewQuestions_RowCancelingEdit"
                OnRowUpdating="GridViewQuestions_RowUpdating"
                OnRowDeleting="GridViewQuestions_RowDeleting">
                <Columns>
                    <asp:BoundField DataField="QuestionText" HeaderText="Question" ReadOnly="true" />
                    <asp:BoundField DataField="OptionA" HeaderText="A" />
                    <asp:BoundField DataField="OptionB" HeaderText="B" />
                    <asp:BoundField DataField="OptionC" HeaderText="C" />
                    <asp:BoundField DataField="OptionD" HeaderText="D" />
                    <asp:BoundField DataField="CorrectOption" HeaderText="Correct" />

                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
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
