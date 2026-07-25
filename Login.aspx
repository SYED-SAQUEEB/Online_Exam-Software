<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>AIT Portal - Login</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        body {
            background: linear-gradient(to bottom right, #c6f6d5, #bee3f8);
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            font-family: 'Segoe UI', sans-serif;
        }

        .flip-container {
            perspective: 1000px;
            width: 400px;
            height: 500px;
        }

        .flipper {
            position: relative;
            width: 100%;
            height: 100%;
            transition: transform 0.8s;
            transform-style: preserve-3d;
        }

        .flip-container.flipped .flipper {
            transform: rotateY(180deg);
        }

        .front, .back {
            position: absolute;
            width: 100%;
            height: 100%;
            backface-visibility: hidden;
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 0 25px rgba(0, 0, 0, 0.1);
        }

        .back {
            transform: rotateY(180deg);
        }

        .input-box {
            width: 100%;
            margin-bottom: 15px;
        }

        .form-input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 8px;
            outline: none;
        }

        .btn {
            width: 100%;
            padding: 12px;
            background: #4299e1;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s ease-in-out;
        }

        .btn:hover {
            background: #2b6cb0;
        }

        .flip-toggle {
            margin-top: 10px;
            color: #4a5568;
            cursor: pointer;
            font-size: 14px;
        }

        .error-text {
            color: red;
            font-size: 14px;
            margin-top: 5px;
            display: block;
        }

        .show-password {
            position: absolute;
            top: 50%;
            right: 12px;
            transform: translateY(-50%);
            cursor: pointer;
            color: #4a5568;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="flip-container" id="flipContainer">
            <div class="flipper">
                <!-- FRONT: Student Login -->
                <div class="front">
                    <h2 class="text-2xl font-bold text-center text-blue-600 mb-6"><i class="fas fa-user-graduate mr-2"></i>Student Login</h2>

                    <div class="input-box">
                        <asp:TextBox ID="txtStudentUsername" runat="server" placeholder="Username" CssClass="form-input" />
                    </div>

                    <div class="input-box relative">
                        <asp:TextBox ID="txtStudentPassword" runat="server" TextMode="Password" placeholder="Password" CssClass="form-input" />
                        <span class="show-password" onclick="togglePassword('txtStudentPassword', this)">
                            <i class="fas fa-eye"></i>
                        </span>
                    </div>

                    <asp:Button ID="btnStudentLogin" runat="server" Text="Login as Student" CssClass="btn" OnClick="btnStudentLogin_Click" />

                    <span class="error-text">
                        <asp:Literal ID="litStudentError" runat="server" />
                    </span>

                    <p class="flip-toggle text-center mt-4" onclick="flipCard()">👮 Are you an Admin? Click here</p>
                </div>

                <!-- BACK: Admin Login -->
                <div class="back">
                    <h2 class="text-2xl font-bold text-center text-purple-600 mb-6"><i class="fas fa-user-shield mr-2"></i>Admin Login</h2>

                    <div class="input-box">
                        <asp:TextBox ID="txtAdminUsername" runat="server" placeholder="Admin Username" CssClass="form-input" />
                    </div>

                    <div class="input-box relative">
                        <asp:TextBox ID="txtAdminPassword" runat="server" TextMode="Password" placeholder="Admin Password" CssClass="form-input" />
                        <span class="show-password" onclick="togglePassword('txtAdminPassword', this)">
                            <i class="fas fa-eye"></i>
                        </span>
                    </div>

                    <asp:Button ID="btnAdminLogin" runat="server" Text="Login as Admin" CssClass="btn" OnClick="btnAdminLogin_Click" />

                    <span class="error-text">
                        <asp:Literal ID="litAdminError" runat="server" />
                    </span>

                    <p class="flip-toggle text-center mt-4" onclick="flipCard()">🎓 Are you a Student? Click here</p>
                </div>
            </div>
        </div>
    </form>

    <script>
        function flipCard() {
            document.getElementById('flipContainer').classList.toggle('flipped');
        }

        function togglePassword(fieldId, iconElement) {
            var textbox = document.getElementById('<%= txtStudentPassword.ClientID %>');
            if (fieldId === 'txtAdminPassword') {
                textbox = document.getElementById('<%= txtAdminPassword.ClientID %>');
            }

            if (textbox.type === "password") {
                textbox.type = "text";
                iconElement.innerHTML = '<i class="fas fa-eye-slash"></i>';
            } else {
                textbox.type = "password";
                iconElement.innerHTML = '<i class="fas fa-eye"></i>';
            }
        }
    </script>
</body>
</html>
