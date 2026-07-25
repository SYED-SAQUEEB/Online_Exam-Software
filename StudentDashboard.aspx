<%@ Page Language="C#" AutoEventWireup="true" CodeFile="StudentDashboard.aspx.cs" Inherits="StudentDashboard" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard</title>
    <!-- Tailwind CSS CDN for modern styling -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Google Fonts: Inter for clean typography -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        /* Custom styles to ensure smooth transitions and consistent font */
        body {
            font-family: 'Inter', sans-serif;
        }
        /* Custom gradient for the main content background */
        .main-content-bg {
            background: linear-gradient(to bottom right, #F0F4F8, #E0E7FF); /* Light blue-gray to very light indigo */
        }
        /* Custom gradient for the sidebar */
        .sidebar-bg {
            background: linear-gradient(to bottom, #1A202C, #2D3748); /* Dark slate to dark gray */
        }
        /* Custom styles for card hover effect */
        .card-hover-effect:hover {
            transform: translateY(-5px); /* Lift effect */
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.15); /* Stronger shadow */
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
    </style>
</head>
<body class="bg-gray-100 min-h-screen">

    <form id="form1" runat="server">
        <div class="flex min-h-screen">

            <!-- Sidebar -->
            <div class="w-64 sidebar-bg text-white p-6 shadow-2xl flex flex-col justify-between">
                <div>
                    <h2 class="text-3xl font-extrabold mb-10 text-center tracking-wide animate-entrance">AIT Portal</h2>
                    <ul class="space-y-4">
                        <li class="animate-entrance animate-entrance-delay-1">
                            <a href="StudentDashboard.aspx" class="flex items-center p-3 rounded-lg hover:bg-blue-700 transition-all duration-300 transform hover:scale-105 group">
                                <span class="mr-3 text-xl group-hover:text-blue-200">🏠</span>
                                <span class="font-medium">Dashboard</span>
                            </a>
                        </li>
                        <li class="animate-entrance animate-entrance-delay-2">
                            <a href="ExamRequests.aspx" class="flex items-center p-3 rounded-lg hover:bg-blue-700 transition-all duration-300 transform hover:scale-105 group">
                                <span class="mr-3 text-xl group-hover:text-blue-200">📝</span>
                                <span class="font-medium">Exam Requests</span>
                            </a>
                        </li>
                        <li class="animate-entrance animate-entrance-delay-3">
                            <a href="AssignedExams.aspx" class="flex items-center p-3 rounded-lg hover:bg-blue-700 transition-all duration-300 transform hover:scale-105 group">
                                <span class="mr-3 text-xl group-hover:text-blue-200">📘</span>
                                <span class="font-medium">Assigned Exams</span>
                            </a>
                        </li>

                        <li class="animate-entrance animate-entrance-delay-3">
                            <a href="ExamRegistration.aspx" class="flex items-center p-3 rounded-lg hover:bg-blue-700 transition-all duration-300 transform hover:scale-105 group">
                                <span class="mr-3 text-xl group-hover:text-blue-200">📘</span>
                                <span class="font-medium">Exam Registration</span>
                            </a>
                        </li>
                        <li class="animate-entrance animate-entrance-delay-4">
                            <a href="Results.aspx" class="flex items-center p-3 rounded-lg hover:bg-blue-700 transition-all duration-300 transform hover:scale-105 group">
                                <span class="mr-3 text-xl group-hover:text-blue-200">📊</span>
                                <span class="font-medium">Results</span>
                            </a>
                        </li>
                    </ul>
                </div>
                <div class="animate-entrance animate-entrance-delay-5">
                    <asp:Button ID="btnLogout" runat="server" Text="🚪 Logout"
                        CssClass="mt-8 bg-red-600 hover:bg-red-700 text-white font-semibold py-3 px-4 rounded-lg shadow-md w-full transition-all duration-300 transform hover:scale-105"
                        OnClick="btnLogout_Click" />
                </div>
            </div>

            <!-- Main Content -->
            <div class="flex-1 p-10 main-content-bg overflow-auto">
                <div class="bg-white rounded-xl shadow-lg p-8 mb-8 animate-entrance">
                    <h1 class="text-5xl font-extrabold text-gray-900 mb-4 tracking-tight">
                        Welcome, <asp:Label ID="lblUser" runat="server" CssClass="text-indigo-600 font-extrabold"></asp:Label>! 👋
                    </h1>
                    <p class="text-xl text-gray-600">You're logged in to your personalized AIT Portal Dashboard.</p>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8 mt-8">
                    <!-- Assigned Exams Card -->
                    <div class="bg-white p-8 rounded-xl shadow-lg border border-gray-200 card-hover-effect transition-all duration-300 animate-entrance animate-entrance-delay-1">
                        <div class="flex items-center mb-4">
                            <span class="text-4xl mr-4 text-indigo-500">📘</span>
                            <h2 class="text-2xl font-bold text-gray-800">Assigned Exams</h2>
                        </div>
                        <p class="text-gray-600 leading-relaxed mb-4">Stay on top of your academic schedule. View all the exams that have been assigned to you, including dates, times, and subjects.</p>
                        <a href="AssignedExams.aspx" class="inline-block bg-indigo-500 hover:bg-indigo-600 text-white font-medium py-2 px-5 rounded-lg transition-all duration-300">View Exams &rarr;</a>
                    </div>

                    <!-- Exam Results Card -->
                    <div class="bg-white p-8 rounded-xl shadow-lg border border-gray-200 card-hover-effect transition-all duration-300 animate-entrance animate-entrance-delay-2">
                        <div class="flex items-center mb-4">
                            <span class="text-4xl mr-4 text-green-500">🏆</span>
                            <h2 class="text-2xl font-bold text-gray-800">Exam Results</h2>
                        </div>
                        <p class="text-gray-600 leading-relaxed mb-4">Track your progress and see how you've performed. Access detailed results for all your completed exams.</p>
                        <a href="Results.aspx" class="inline-block bg-green-500 hover:bg-green-600 text-white font-medium py-2 px-5 rounded-lg transition-all duration-300">Check Results &rarr;</a>
                    </div>

                    <!-- New Card: Request Exam (Example) -->
                    <div class="bg-white p-8 rounded-xl shadow-lg border border-gray-200 card-hover-effect transition-all duration-300 animate-entrance animate-entrance-delay-3">
                        <div class="flex items-center mb-4">
                            <span class="text-4xl mr-4 text-purple-500">✨</span>
                            <h2 class="text-2xl font-bold text-gray-800">Request New Exam</h2>
                        </div>
                        <p class="text-gray-600 leading-relaxed mb-4">Need to take a specific exam? Submit a new request here and get it approved by the administration.</p>
                        <a href="ExamRequests.aspx" class="inline-block bg-purple-500 hover:bg-purple-600 text-white font-medium py-2 px-5 rounded-lg transition-all duration-300">Make Request &rarr;</a>
                    </div>
                </div>
            </div>

        </div>
    </form>
</body>
</html>
