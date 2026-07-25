<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ProctoringViolations.aspx.cs" Inherits="ProctoringViolations" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Proctoring Violations Log</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        /* Custom styles for a more polished look */
        body {
            font-family: 'Inter', sans-serif;
            background-image: linear-gradient(to right top, #d1d5db, #e0e0e0, #ececec, #f6f6f6, #ffffff); /* Light gradient background */
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .container-card {
            background-color: #ffffff;
            border-radius: 1.5rem; /* More rounded corners */
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04); /* Deeper shadow */
            padding: 2.5rem; /* Increased padding */
            max-width: 90%; /* Responsive max-width */
            width: 100%;
        }

        h2 {
            text-align: center;
            color: #dc2626; /* Red-700 */
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1); /* Subtle text shadow */
            margin-bottom: 2rem; /* More space below heading */
        }

        .form-label {
            font-weight: 600; /* Semi-bold */
            color: #374151; /* Gray-700 */
            margin-bottom: 0.5rem;
        }

        .form-select {
            width: 100%;
            padding: 0.75rem 1rem; /* Larger padding for dropdown */
            border: 1px solid #d1d5db; /* Gray-300 */
            border-radius: 0.75rem; /* Rounded corners */
            appearance: none; /* Remove default arrow */
            background-color: #f9fafb; /* Light gray background */
            transition: border-color 0.2s ease-in-out, box-shadow 0.2s ease-in-out;
        }

        .form-select:focus {
            outline: none;
            border-color: #ef4444; /* Red-500 on focus */
            box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.2); /* Focus ring */
        }

        /* GridView Styling */
        .gridview-container {
            overflow-x: auto; /* Enable horizontal scrolling for small screens */
            border-radius: 1rem; /* Rounded corners for the whole grid container */
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
        }

        .gridview-table {
            width: 100%;
            min-width: 768px; /* Ensure minimum width for desktop view */
            border-collapse: separate; /* Allows border-radius on cells */
            border-spacing: 0;
        }

        .gridview-header th {
            background-color: #dc2626; /* Red-700 */
            color: #ffffff;
            padding: 1rem 1.5rem; /* Increased padding */
            text-align: left;
            font-weight: 700; /* Bold headers */
            text-transform: uppercase;
            letter-spacing: 0.05em;
            font-size: 0.875rem; /* Smaller font size for headers */
        }

        .gridview-header th:first-child {
            border-top-left-radius: 1rem; /* Rounded top-left corner */
        }

        .gridview-header th:last-child {
            border-top-right-radius: 1rem; /* Rounded top-right corner */
        }

        .gridview-row td {
            padding: 1rem 1.5rem;
            border-bottom: 1px solid #e5e7eb; /* Gray-200 */
            background-color: #ffffff;
            transition: background-color 0.2s ease-in-out;
        }

        .gridview-row:hover td {
            background-color: #f3f4f6; /* Gray-50 on hover */
        }

        .gridview-row:last-child td {
            border-bottom: none; /* No border for the last row */
        }

        .gridview-row:last-child td:first-child {
            border-bottom-left-radius: 1rem; /* Rounded bottom-left corner */
        }

        .gridview-row:last-child td:last-child {
            border-bottom-right-radius: 1rem; /* Rounded bottom-right corner */
        }

        .gridview-row a {
            color: #2563eb; /* Blue-600 for links */
            text-decoration: none;
            font-weight: 500;
            transition: color 0.2s ease-in-out;
        }

        .gridview-row a:hover {
            color: #1d4ed8; /* Darker blue on hover */
            text-decoration: underline;
        }

        /* Highlight for Violation Type column (3rd column) */
        .gridview-row td:nth-child(3) {
            background-color: #fef2f2; /* Light red background */
            color: #b91c1c; /* Darker red text */
            font-weight: 600; /* Semi-bold text */
        }

        /* Back Button Styling */
        .back-button {
            display: block; /* Make it a block element to center */
            margin: 2rem auto 0 auto; /* Center the button and add top margin */
            background-color: #4b5563; /* Gray-700 */
            color: #ffffff;
            padding: 0.75rem 1.5rem; /* Increased padding */
            border-radius: 0.75rem; /* Rounded corners */
            font-weight: 600;
            transition: background-color 0.2s ease-in-out, transform 0.1s ease-in-out;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            text-decoration: none; /* Remove underline for button text */
            cursor: pointer;
        }

        .back-button:hover {
            background-color: #1f2937; /* Gray-900 on hover */
            transform: translateY(-2px); /* Slight lift effect */
        }

        .back-button:active {
            transform: translateY(0); /* Press down effect */
        }
    </style>
</head>
<body class="bg-gray-100 p-6">
    <form id="form1" runat="server">
        <div class="max-w-6xl mx-auto container-card">
            <h2 class="text-3xl font-bold text-red-700 mb-6">🚨 Proctoring Violations Log</h2>

            <!-- Filter by Exam -->
            <div class="mb-6">
                <label class="block mb-2 font-semibold form-label">Filter by Exam:</label>
                <asp:DropDownList ID="ddlExams" runat="server" CssClass="form-select"
                    AutoPostBack="true" OnSelectedIndexChanged="ddlExams_SelectedIndexChanged" />
            </div>

            <!-- Violations Grid -->
            <div class="gridview-container">
                <asp:GridView ID="GridViewViolations" runat="server" AutoGenerateColumns="False"
                    CssClass="gridview-table"
                    HeaderStyle-CssClass="gridview-header"
                    RowStyle-CssClass="gridview-row">
                    <Columns>
                        <asp:BoundField DataField="StudentName" HeaderText="Student" />
                        <asp:BoundField DataField="ExamTitle" HeaderText="Exam" />
                        <asp:BoundField DataField="ViolationType" HeaderText="Violation Type" />
                        <asp:BoundField DataField="ViolationTime" HeaderText="Time" DataFormatString="{0:yyyy-MM-dd hh:mm tt}" />
                        <asp:HyperLinkField DataTextField="ScreenshotPath" HeaderText="Screenshot"
                            DataNavigateUrlFields="ScreenshotPath" Target="_blank" Text="View" />
                    </Columns>
                </asp:GridView>
            </div>

            <!-- Back Button -->
            <div class="mt-8 text-center">
                <asp:Button ID="btnBack" runat="server" Text="🔙 Back to Dashboard"
                    CssClass="back-button"
                    OnClick="btnBack_Click" />
            </div>
        </div>
    </form>
</body>
</html>
