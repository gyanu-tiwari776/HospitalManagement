<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="HospitalSettings.aspx.cs" Inherits="HospitalManagement.MyProject.Admin_Portal.HospitalSettings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- SweetAlert2 context library is already inherited from master head layer -->
    <style>
        :root {
            --primary-bg: #0c1b19;
            --accent-teal: #00796b;
            --cyan-accent: #4dd0e1;
            --soft-light: #f4f7f6;
            --border-muted: #e2e8f0;
            --card-shadow: 0 10px 30px rgba(0, 121, 107, 0.05);
            --brand-glow: #10b981;
            --primary-dark: #0f172a;
        }

        .settings-container {
            max-width: 1100px; margin: 40px auto;
            display: grid; grid-template-columns: 1fr; gap: 35px;
            box-sizing: border-box;
            padding: 0 24px;
        }

        /* Master Layout Header Grouping */
        .master-header-container { 
            display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 5px; 
        }
        .brand-heading-group { display: flex; flex-direction: column; gap: 8px; }
        .brand-heading-group h2.main-title { font-size: 28px; font-weight: 700; color: var(--primary-dark); margin: 0; }

        .premium-card {
            background: #ffffff; border-radius: 16px;
            box-shadow: var(--card-shadow);
            border: 1px solid var(--border-muted); padding: 35px;
            box-sizing: border-box; position: relative; overflow: hidden;
        }
        .premium-card::before {
            content: ''; position: absolute; top: 0; left: 0; right: 0;
            height: 5px; background: linear-gradient(90deg, var(--accent-teal), var(--cyan-accent));
        }
        
        .header-area {
            display: flex; justify-content: space-between; align-items: center;
            border-bottom: 1px solid #f1f5f9; padding-bottom: 20px; margin-bottom: 30px;
        }
        h2.panel-inner-title {
            color: #004d40; font-size: 20px; font-weight: 800; margin: 0;
            display: flex; align-items: center; gap: 12px; letter-spacing: -0.5px;
        }
        .meta-stamp {
            background: rgba(0, 121, 107, 0.06); color: var(--accent-teal);
            padding: 6px 14px; border-radius: 30px; font-size: 13px; font-weight: 600;
            display: flex; align-items: center; gap: 8px;
        }

        .form-grid {
            display: grid; grid-template-columns: repeat(2, 1fr); gap: 24px;
        }
        .full-width { grid-column: span 2; }

        .form-group { margin-bottom: 5px; }
        .form-group label {
            display: block; font-weight: 700; font-size: 13px; color: #475569;
            margin-bottom: 9px; text-transform: uppercase; letter-spacing: 0.5px;
        }
        .input-wrapper { position: relative; display: flex; align-items: center; }
        .input-wrapper i { position: absolute; left: 16px; color: #94a3b8; font-size: 16px; }
        
        .form-control {
            width: 100%; padding: 13px 15px 13px 46px; border: 1.5px solid var(--border-muted);
            border-radius: 8px; font-size: 15px; color: #0f172a; background-color: #f8fafc;
            box-sizing: border-box; transition: all 0.3s ease;
        }
        .form-control:focus {
            background-color: #ffffff; border-color: var(--accent-teal);
            box-shadow: 0 0 0 4px rgba(0, 121, 107, 0.1); outline: none;
        }
        
        .action-bar {
            display: flex; justify-content: flex-end; margin-top: 35px;
            border-top: 1px solid #f1f5f9; padding-top: 25px;
        }
        .btn-submit {
            background: linear-gradient(135deg, var(--primary-bg), var(--accent-teal));
            color: #ffffff; border: none; padding: 14px 35px;
            font-size: 15px; font-weight: 600; border-radius: 8px; cursor: pointer;
            box-shadow: 0 4px 15px rgba(0, 121, 107, 0.2); transition: all 0.3s ease;
            display: flex; align-items: center; gap: 10px;
        }
        .btn-submit:hover { transform: translateY(-2px); filter: brightness(1.15); }

        /* Current Setup Summary Panel */
        .live-preview-grid {
            display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; margin-top: 10px;
        }
        .preview-box {
            background: #f8fafc; border: 1px dashed var(--border-muted);
            border-radius: 10px; padding: 18px; display: flex; align-items: center; gap: 15px;
        }
        .preview-box i {
            font-size: 22px; color: var(--accent-teal); background: #ffffff;
            width: 45px; height: 45px; border-radius: 50%; display: flex;
            align-items: center; justify-content: center; box-shadow: 0 4px 10px rgba(0,0,0,0.02);
        }
        .preview-text p { margin: 0; font-size: 12px; color: #64748b; text-transform: uppercase; font-weight: 600; }
        .preview-text h4 { margin: 4px 0 0 0; font-size: 14.5px; color: #1e293b; font-weight: 700; }
    </style>

    <script type="text/javascript">
        window.triggerAlert = (type, title, message) => {
            if (typeof firePremiumAlert === "function") {
                firePremiumAlert(title, message, type);
            } else {
                Swal.fire({
                    icon: type, title: title, text: message,
                    confirmButtonColor: '#00796b', timer: 3000
                });
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- ScriptManager injected at the top to support asynchronous controls securely -->
    <asp:ScriptManager ID="smSettings" runat="server" />
        
    <div class="settings-container">
        
        <!-- Master Brand Header Section -->
        <div class="master-header-container">
            <div class="brand-heading-group">
                <h2 class="main-title">Hospital Configuration Control</h2>
            </div>
        </div>
        
        <!-- Master Settings Card -->
        <div class="premium-card">
            <div class="header-area">
                <h2 class="panel-inner-title"><i class="fa-solid fa-sliders" style="color:var(--accent-teal);"></i> System Parameter Controls</h2>
                <div class="meta-stamp">
                    <i class="fa-solid fa-clock-rotate-left"></i>
                    Last Logged Update: <asp:Label ID="lblLastUpdated" runat="server" Text="Never"></asp:Label>
                </div>
            </div>

            <!-- Input Fields Matrix -->
            <div class="form-grid">
                <div class="form-group full-width">
                    <label>Hospital Legal Identity Title</label>
                    <div class="input-wrapper"><i class="fa-solid fa-hospital"></i>
                        <asp:TextBox ID="txtHospitalName" runat="server" CssClass="form-control" placeholder="e.g. CarePulse Super Speciality Hospital" required="true" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Central Gateway Contact Number</label>
                    <div class="input-wrapper"><i class="fa-solid fa-phone-volume"></i>
                        <asp:TextBox ID="txtContactNumber" runat="server" CssClass="form-control" placeholder="e.g. +91 98765-43210" required="true" MaxLength="20" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Official Node Mail ID</label>
                    <div class="input-wrapper"><i class="fa-solid fa-envelope-open-text"></i>
                        <asp:TextBox ID="txtEmailID" runat="server" CssClass="form-control" TextMode="Email" placeholder="e.g. support@carepulse.com" required="true" />
                    </div>
                </div>
            </div>

            <div class="action-bar">
                <asp:Button ID="btnSaveSettings" runat="server" Text="Save Configuration" CssClass="btn-submit" OnClick="btnSaveSettings_Click" />
            </div>
        </div>

        <!-- Current Active Settings View Matrix -->
        <div class="premium-card">
            <h2 class="panel-inner-title" style="font-size:18px; margin-bottom:20px;"><i class="fa-solid fa-circle-check" style="color:#10b981;"></i> Current Operational Metadata</h2>
            <div class="live-preview-grid">
                <div class="preview-box">
                    <i class="fa-solid fa-building"></i>
                    <div class="preview-text">
                        <p>Institution</p>
                        <h4><asp:Label ID="lblPreviewName" runat="server" Text="---"></asp:Label></h4>
                    </div>
                </div>
                <div class="preview-box">
                    <i class="fa-solid fa-headset"></i>
                    <div class="preview-text">
                        <p>Contact Line</p>
                        <h4><asp:Label ID="lblPreviewPhone" runat="server" Text="---"></asp:Label></h4>
                    </div>
                </div>
                <div class="preview-box">
                    <i class="fa-solid fa-at"></i>
                    <div class="preview-text">
                        <p>Mail Server</p>
                        <h4><asp:Label ID="lblPreviewEmail" runat="server" Text="---"></asp:Label></h4>
                    </div>
                </div>
            </div>
        </div>

    </div>
</asp:Content>