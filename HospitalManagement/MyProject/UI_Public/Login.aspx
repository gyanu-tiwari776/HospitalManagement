<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="HospitalManagement.MyProject.UI_Public.Login" Title="CarePulse | Authorization Portal" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- Component Specific Premium Styles -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/aos/2.3.4/aos.css" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script src="https://unpkg.com/typewriter-effect@latest/dist/core.js"></script>

    <style>
        :root {
            --primary-bg: #4682B4;
            --dark-blue: #2c3e50;
            --light-gray: #f8f9fa;
            --border-color: #e2e8f0;
            --accent-blue: #3498db;
        }

        .login-workspace-wrapper {
            padding: 60px 0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: calc(100vh - 140px); /* Adjusts perfectly between master header & footer */
        }

        .main-container {
            display: flex;
            width: 1000px;
            height: 600px;
            background: #ffffff;
            border-radius: 16px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.08);
            overflow: hidden;
        }

        .left-panel {
            flex: 1.1;
            position: relative;
            background-image: linear-gradient(135deg, rgba(44, 62, 80, 0.85) 0%, rgba(70, 130, 180, 0.9) 100%), 
                              url('https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?auto=format&fit=crop&w=1000&q=80');
            background-size: cover;
            background-position: center center;
            background-repeat: no-repeat;
            padding: 40px;
            color: white;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            z-index: 1;
        }

        .brand-header h2 {
            margin: 0;
            font-size: 28px;
            letter-spacing: 1px;
            display: flex;
            align-items: center;
            gap: 10px;
            text-shadow: 0 2px 4px rgba(0,0,0,0.3);
        }

        .typewriter-wrapper {
            font-size: 24px;
            line-height: 1.6;
            font-weight: 500;
            min-height: 120px;
            margin-top: -20px;
            text-shadow: 0 2px 8px rgba(0,0,0,0.3);
        }

        .brand-footer p {
            font-size: 14px;
            opacity: 0.95;
            margin: 0;
            line-height: 1.5;
            text-shadow: 0 1px 3px rgba(0,0,0,0.3);
        }

        .right-panel {
            flex: 1;
            padding: 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            background: #ffffff;
        }

        .form-header h3 {
            margin: 0 0 5px 0;
            font-size: 26px;
            color: var(--dark-blue);
            font-weight: 700;
        }

        .form-header p {
            margin: 0 0 30px 0;
            color: #64748b;
            font-size: 14px;
        }

        .form-group {
            position: relative;
            margin-bottom: 22px;
        }

        .form-group > i:first-of-type {
            position: absolute;
            left: 14px;
            top: 38px;
            color: #94a3b8;
            font-size: 16px;
            z-index: 2;
        }

        .toggle-password {
            position: absolute;
            right: 14px;
            top: 38px;
            color: #94a3b8;
            font-size: 16px;
            z-index: 10;
            cursor: pointer;
            transition: color 0.2s ease;
        }

        .toggle-password:hover {
            color: var(--accent-blue);
        }

        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 8px;
            color: #475569;
        }

        .form-control {
            width: 100%;
            padding: 12px 40px 12px 40px;
            border: 1.5px solid var(--border-color);
            border-radius: 8px;
            box-sizing: border-box;
            font-size: 14px;
            background: #f8fafc;
            transition: all 0.25s ease-in-out;
            color: #1e293b;
        }

        .form-control:focus {
            border-color: var(--accent-blue);
            background: #ffffff;
            box-shadow: 0 0 0 4px rgba(52, 152, 219, 0.18);
            outline: none;
        }

        .btn-login {
            width: 100%;
            background: var(--dark-blue);
            color: white;
            padding: 14px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            margin-top: 15px;
            transition: all 0.2s ease;
            box-shadow: 0 4px 12px rgba(44,62,80,0.2);
        }

        .btn-login:hover {
            background: #1e293b;
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(44,62,80,0.3);
        }

        .toggle-link {
            text-align: center;
            margin-top: 25px;
            font-size: 14px;
            color: #64748b;
        }

        .toggle-link a {
            color: var(--accent-blue);
            text-decoration: none;
            font-weight: 600;
        }

        .toggle-link a:hover {
            text-decoration: underline;
        }
    </style>

    <script type="text/javascript">
        window.triggerAlert = function (status, headline, bodyText) {
            Swal.fire({
                icon: status,
                title: headline,
                text: bodyText,
                confirmButtonColor: '#2c3e50'
            });
        };

        function togglePasswordVisibility() {
            const passwordField = document.getElementById('<%= txtPassword.ClientID %>');
            const eyeIcon = document.getElementById('eyeIcon');
            
            if (passwordField.type === "password") {
                passwordField.type = "text";
                eyeIcon.classList.remove("fa-eye");
                eyeIcon.classList.add("fa-eye-slash");
            } else {
                passwordField.type = "password";
                eyeIcon.classList.remove("fa-eye-slash");
                eyeIcon.classList.add("fa-eye");
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="login-workspace-wrapper">
        <div class="main-container" data-aos="zoom-in" data-aos-duration="800">
            
            <!-- Left Branding Info Section -->
            <div class="left-panel">
                <div class="brand-header">
                    <h2><i class="fa-solid fa-stethoscope"></i> CarePulse</h2>
                </div>
                
                <div class="typewriter-wrapper">
                    <span id="typewriter"></span>
                </div>
                
                <div class="brand-footer">
                    <p>Empowering Healthcare, One Click at a Time.<br />Your Health, Your Records, Your Control.</p>
                </div>
            </div>
            
            <!-- Right Authorization Controls Section -->
            <div class="right-panel">
                <div class="form-header">
                    <h3>System Access Portal</h3>
                    <p>Enter credentials to access authorized modules</p>
                </div>

                <div class="form-group">
                    <label>Username Account Identity</label>
                    <i class="fa-solid fa-user"></i>
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter username"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Access Security Key (Password)</label>
                    <i class="fa-solid fa-lock"></i>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="••••••••"></asp:TextBox>
                    <i class="fa-solid fa-eye toggle-password" id="eyeIcon" onclick="togglePasswordVisibility()"></i>
                </div>

                <div class="form-group">
                    <label>Verification Profile (User Role)</label>
                    <i class="fa-solid fa-user-tag"></i>
                    <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-control">
                        <asp:ListItem Value="0" Text="-- Verify Active Domain --"></asp:ListItem>
                        <asp:ListItem Value="Admin" Text="Admin / Super Admin"></asp:ListItem>
                        <asp:ListItem Value="Doctor" Text="Doctor"></asp:ListItem>
                        <asp:ListItem Value="Nurse" Text="Nurse"></asp:ListItem>
                        <asp:ListItem Value="Receptionist" Text="Receptionist"></asp:ListItem>
                        <asp:ListItem Value="Pharmacist" Text="Pharmacist"></asp:ListItem>
                        <asp:ListItem Value="Lab Technician" Text="Lab Technician"></asp:ListItem>
                        <asp:ListItem Value="Accountant" Text="Accountant"></asp:ListItem>
                        <asp:ListItem Value="Patient" Text="Patient (Portal/App user)"></asp:ListItem>
                    </asp:DropDownList>
                </div>

                <asp:Button ID="btnLogin" runat="server" Text="Log In To Network" CssClass="btn-login" OnClick="btnLogin_Click" />

                <div class="toggle-link">
                    New staff element? <a href="Register.aspx">Register First</a>
                </div>
            </div>
        </div>
    </div>

    <!-- Script triggers execution inside Content limits -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/aos/2.3.4/aos.js"></script>
    <script type="text/javascript">
        AOS.init();

        const txtNode = document.getElementById('typewriter');
        const typewriter = new Typewriter(txtNode, {
            loop: true,
            delay: 45
        });

        typewriter
            .typeString('Accessing CarePulse Diagnostic Framework...')
            .pauseFor(1500)
            .deleteAll()
            .typeString('Validating System Security Boundaries...')
            .pauseFor(1500)
            .deleteAll()
            .typeString('Connecting to Centralized Hospital Database Engine...')
            .pauseFor(2000)
            .start();
    </script>
</asp:Content>