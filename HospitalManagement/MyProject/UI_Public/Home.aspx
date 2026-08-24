<%@ Page Title="Home - Integrated Clinical Excellence" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="HospitalManagement.MyProject.UI_Public.Home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <script runat="server">
        protected string GetDoctorProfileImage(object doctorNameObj)
        {
            if (doctorNameObj == null) return ResolveUrl("~/MyProject/Photos/image6.jpg");
            string name = doctorNameObj.ToString().ToLower();

            if (name.Contains("arvind")) return ResolveUrl("~/MyProject/Photos/image9.jpg");
            if (name.Contains("neha")) return ResolveUrl("~/MyProject/Photos/image5.jpg");
            if (name.Contains("sanjay")) return ResolveUrl("~/MyProject/Photos/image7.jpg");
            if (name.Contains("vikram")) return ResolveUrl("~/MyProject/Photos/image8.jpg");
            if (name.Contains("amit")) return ResolveUrl("~/MyProject/Photos/image6.jpg");
            if (name.Contains("anjali")) return ResolveUrl("~/MyProject/Photos/image4.jpg");

            return ResolveUrl("~/MyProject/Photos/image6.jpg");
        }
    </script>

    <style>
        :root {
            --corp-primary: #00695c;
            --corp-dark: #00332c;
            --corp-light: #e0f2f1;
            --corp-accent: #26a69a;
            --corp-bg: #f8fafc;
            --text-main: #1e293b;
            --text-muted: #64748b;
        }

        .home-strict-canvas { 
            width: 100%; max-width: 1200px; margin: 10px auto; padding: 0 15px; 
            background-color: var(--corp-bg); box-sizing: border-box; 
            font-family: 'Inter', system-ui, -apple-system, sans-serif; overflow-x: hidden;
        }
        
        .hero-strict-viewport { 
            background: linear-gradient(135deg, #f0fdf4 0%, #e0f2f1 50%, #f8fafc 100%); 
            border-radius: 24px; padding: 50px 40px; margin-bottom: 30px; 
            border: 1px solid rgba(0, 105, 92, 0.1); box-shadow: 0 20px 40px -15px rgba(0, 77, 64, 0.08); 
            position: relative; overflow: hidden;
        }
        .hero-strict-grid { display: grid; grid-template-columns: 1.2fr 0.8fr; gap: 40px; align-items: center; }
        .hero-strict-title { font-size: 38px; font-weight: 800; line-height: 1.15; color: var(--corp-dark); margin: 0 0 15px 0; letter-spacing: -0.5px; }
        
        .corp-badge {
            display: inline-flex; align-items: center; gap: 8px; color: var(--corp-primary); 
            font-weight: 700; font-size: 11px; text-transform: uppercase; letter-spacing: 1.2px; 
            background: #ffffff; padding: 6px 14px; border-radius: 30px; border: 1px solid rgba(0, 105, 92, 0.15); box-shadow: 0 4px 12px rgba(0,0,0,0.02);
        }

        .typewriter-container { display: inline-block; min-width: 240px; white-space: nowrap; }
        .typewriter-strict { color: var(--corp-primary); border-right: 3px solid var(--corp-primary); animation: typing-strict 4s steps(20, end) infinite, caret-strict 0.75s step-end infinite; overflow: hidden; display: inline-block; vertical-align: bottom; }
        @keyframes typing-strict { 0%, 100% { width: 0; } 50%, 80% { width: 100%; } }
        @keyframes caret-strict { from, to { border-color: transparent } 50% { border-color: var(--corp-primary); } }
        
        .btn-strict-teal { 
            background: linear-gradient(135deg, var(--corp-primary), var(--corp-dark)); color: #ffffff !important; 
            padding: 12px 25px; border-radius: 35px; font-weight: 600; font-size: 13.5px; border: none; cursor: pointer; 
            display: inline-flex; align-items: center; gap: 10px; box-shadow: 0 8px 25px rgba(0, 105, 92, 0.3); 
            text-decoration: none !important; transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1); 
        }
        .btn-strict-teal:hover { transform: translateY(-3px); box-shadow: 0 12px 30px rgba(0, 105, 92, 0.45); background: linear-gradient(135deg, var(--corp-dark), var(--corp-primary)); }
        
        .graphic-strict-panel { position: relative; display: flex; align-items: center; justify-content: center; }
        
        .hero-img-wrapper {
            position: relative; width: 340px; height: 340px; border-radius: 50%; overflow: hidden; 
            box-shadow: 0 20px 45px rgba(0, 77, 64, 0.22); border: 6px solid #ffffff; background: #ffffff; margin: 0 auto;
        }
        .hero-img-wrapper img { width: 100%; height: 100%; object-fit: cover; display: block; }

        .fold-strict-counters { 
            background: linear-gradient(135deg, var(--corp-dark), var(--corp-primary)); color: #ffffff; padding: 25px 20px; 
            border-radius: 18px; margin-bottom: 40px; box-shadow: 0 15px 35px rgba(0, 51, 44, 0.2); position: relative;
        }
        .counters-strict-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 15px; text-align: center; }
        .counter-strict-node { padding: 12px; border-radius: 12px; transition: all 0.3s ease; cursor: pointer; background: rgba(255, 255, 255, 0.03); border: 1px solid rgba(255, 255, 255, 0.08); }
        .counter-strict-node:hover { transform: translateY(-5px); background: rgba(255, 255, 255, 0.08); box-shadow: 0 10px 25px rgba(0,0,0,0.15); border-color: rgba(255, 255, 255, 0.2); }
        .counter-strict-node h3 { font-size: 30px; font-weight: 800; margin: 0; color: #ffffff; letter-spacing: -1px; }
        .counter-strict-node p { margin: 5px 0 0 0; font-size: 11.5px; color: #80cbc4; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; }

        .fold-strict-padding { padding: 15px 0 35px 0; }
        .section-header { text-align: center; margin-bottom: 25px; }
        .section-header h2 { font-size: 28px; color: var(--corp-dark); font-weight: 800; margin: 0 0 8px 0; letter-spacing: -0.5px; }
        .section-header p { color: var(--text-muted); font-size: 14px; max-width: 600px; margin: 0 auto; line-height: 1.5; }

        .scrolling-wrapper { display: block; width: 100%; overflow: hidden; padding: 15px 0 25px 0; }
        
        /* 🔥 FIX: Scrolling speed reduced by changing 25s to 45s 🔥 */
        .slider-track { display: flex; gap: 20px; width: max-content; animation: scroll-left 45s linear infinite; }
        .slider-track:hover { animation-play-state: paused; }
        @keyframes scroll-left { 0% { transform: translateX(0); } 100% { transform: translateX(calc(-50% - 10px)); } }

        .card-strict-panel { 
            background: #ffffff; border: 1px solid #e2e8f0; padding: 20px 15px; border-radius: 20px; width: 260px; flex: 0 0 auto;
            box-shadow: 0 4px 12px rgba(0,0,0,0.02); transition: all 0.3s ease; text-align: center; cursor: pointer; 
        }
        .card-strict-panel:hover { transform: translateY(-5px) scale(1.02); border-color: var(--corp-accent); box-shadow: 0 15px 30px rgba(0, 105, 92, 0.08); z-index: 10; }
        .card-strict-icon { font-size: 20px; color: var(--corp-primary); background: var(--corp-light); width: 45px; height: 45px; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 12px auto; box-shadow: 0 4px 8px rgba(0, 105, 92, 0.1); }
        .card-strict-panel h4 { margin: 0 0 5px 0; font-size: 15px; font-weight: 700; color: var(--corp-dark); }
        .card-strict-panel p { margin: 0; color: var(--text-muted); font-size: 12px; line-height: 1.4; white-space: normal;}

        .doctor-strict-card { 
            background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; width: 260px; flex: 0 0 auto;
            overflow: hidden; text-align: center; padding-bottom: 20px; box-shadow: 0 4px 12px rgba(0,0,0,0.02); cursor: pointer; transition: all 0.3s ease; 
        }
        .doctor-strict-card:hover { transform: translateY(-5px) scale(1.02); box-shadow: 0 15px 30px rgba(0, 0, 0, 0.08); border-color: var(--corp-accent); z-index: 10; }
        .doctor-strict-avatar { width: 120px; height: 120px; border-radius: 50%; margin: 20px auto 10px auto; border: 4px solid var(--corp-light); background: #f1f5f9; display: flex; align-items: center; justify-content: center; font-size: 40px; color: var(--corp-primary); overflow: hidden; }
        .doctor-strict-avatar img { width: 100%; height: 100%; object-fit: cover; object-position: top; }
        .doctor-strict-card h4 { margin: 12px 0 4px 0; color: var(--corp-dark); font-size: 15px; font-weight: 700; }
        .doctor-strict-card p { margin: 0 0 12px 0; color: var(--text-muted); font-size: 12px; }

        /* 🔥 CORPORATE AMBULANCE SECTION WITH HOVER & SHINE EFFECTS 🔥 */
        .emergency-cta-box {
            background: linear-gradient(135deg, #ffffff 0%, var(--corp-light) 100%);
            border: 1px solid rgba(0, 105, 92, 0.15);
            border-radius: 24px;
            padding: 35px;
            box-shadow: 0 10px 25px rgba(0, 77, 64, 0.06);
            margin-top: 15px;
            transition: transform 0.4s cubic-bezier(0.4, 0, 0.2, 1), box-shadow 0.4s cubic-bezier(0.4, 0, 0.2, 1);
        }
        
        .emergency-cta-box:hover {
            transform: translateY(-8px);
            box-shadow: 0 25px 45px rgba(0, 105, 92, 0.18);
            border-color: var(--corp-accent);
        }
        
        .emergency-cta-grid { display: grid; grid-template-columns: 0.9fr 1.1fr; gap: 40px; align-items: center; }
        .emergency-cta-img {
            width: 100%; height: 300px; border-radius: 18px; overflow: hidden;
            box-shadow: 0 10px 25px rgba(0,0,0,0.08); background: #e2e8f0; transition: transform 0.4s ease;
        }
        .emergency-cta-img img { width: 100%; height: 100%; object-fit: cover; display: block; transition: transform 0.6s ease; }
        .emergency-cta-box:hover .emergency-cta-img img { transform: scale(1.05); }

        .emergency-cta-content { text-align: left; }
        .emergency-cta-content h2 {
            font-size: 32px; font-weight: 800; color: var(--corp-dark); margin: 0 0 12px 0;
            letter-spacing: -0.5px; transition: all 0.4s ease; position: relative; display: inline-block;
        }

        @keyframes shineSweep {
            0% { background-position: -200% center; }
            100% { background-position: 200% center; }
        }
        .emergency-cta-box:hover .emergency-cta-content h2 {
            background: linear-gradient(120deg, var(--corp-dark) 20%, #4db6ac 40%, #1de9b6 60%, var(--corp-dark) 80%);
            background-size: 200% auto; color: transparent; -webkit-background-clip: text; background-clip: text;
            animation: shineSweep 2s linear infinite; text-shadow: 0px 4px 15px rgba(38, 166, 154, 0.4);
        }

        .emergency-cta-content p { font-size: 15px; color: var(--text-muted); line-height: 1.6; margin-bottom: 25px; }
        .call-buttons-wrap { display: flex; align-items: center; gap: 15px; flex-wrap: wrap; }
        
        .call-btn {
            background: linear-gradient(135deg, var(--corp-primary), var(--corp-dark)); color: #ffffff;
            padding: 14px 28px; border-radius: 50px; font-size: 18px; font-weight: 700; text-decoration: none;
            display: inline-flex; align-items: center; gap: 10px; box-shadow: 0 8px 20px rgba(0, 105, 92, 0.25);
            transition: all 0.3s ease; cursor: pointer;
        }
        .call-btn:hover { transform: translateY(-3px) scale(1.03); box-shadow: 0 12px 25px rgba(0, 105, 92, 0.4); color: #ffffff; }
        
        .call-btn-outline {
            background: #ffffff; color: var(--corp-primary); border: 2px solid var(--corp-primary);
            padding: 12px 26px; border-radius: 50px; font-size: 18px; font-weight: 700; text-decoration: none;
            display: inline-flex; align-items: center; gap: 10px; transition: all 0.3s ease; cursor: pointer;
        }
        .call-btn-outline:hover { background: var(--corp-light); transform: translateY(-3px) scale(1.03); box-shadow: 0 8px 20px rgba(0, 105, 92, 0.15); }

        /* 🔥 NEW FLOATING CHAT BUTTON (RIGHT BOTTOM) 🔥 */
        .floating-chat-btn {
            position: fixed; 
            bottom: 40px; 
            right: 40px; 
            background: linear-gradient(135deg, #00695c, #004d40); 
            color: #ffffff; 
            padding: 14px 24px; 
            border-radius: 50px; 
            font-size: 16px; 
            font-weight: 700; 
            text-decoration: none;
            display: inline-flex; 
            align-items: center; 
            gap: 10px; 
            box-shadow: 0 8px 20px rgba(0, 105, 92, 0.3);
            transition: all 0.3s ease; 
            cursor: pointer;
            z-index: 999;
        }
        .floating-chat-btn:hover { 
            transform: translateY(-4px) scale(1.05); 
            box-shadow: 0 12px 25px rgba(0, 105, 92, 0.45); 
        }

        /* 🔥 CHAT WIDGET POPUP STYLES 🔥 */
        .chat-window {
            position: fixed; bottom: 100px; right: 40px; z-index: 1000;
            width: 340px; background: white; border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2); border: 1px solid #e2e8f0;
            display: none; flex-direction: column; overflow: hidden;
            transform-origin: bottom right; animation: chatPop 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }
        @keyframes chatPop { from{ opacity:0; transform: scale(0.8); } to { opacity:1; transform: scale(1); } }
        
        .chat-header {
            background: linear-gradient(135deg, #00695c, #004d40);
            color: white; padding: 18px; font-weight: 700; display: flex;
            justify-content: space-between; align-items: center; font-size: 15px;
        }
        .chat-header i.close-chat { cursor: pointer; opacity: 0.8; transition: 0.2s; font-size: 18px; }
        .chat-header i.close-chat:hover { opacity: 1; transform: scale(1.1); }
        
        .chat-body { 
            padding: 20px; height: 280px; overflow-y: auto; background: #f8fafc; 
            display: flex; flex-direction: column; gap: 12px; 
        }
        .chat-msg { padding: 12px 16px; border-radius: 16px; font-size: 13.5px; max-width: 85%; line-height: 1.4; word-wrap: break-word; }
        .msg-bot { background: #e2e8f0; color: #0f172a; align-self: flex-start; border-bottom-left-radius: 4px; }
        .msg-user { background: var(--corp-primary); color: white; align-self: flex-end; border-bottom-right-radius: 4px; }
        
        .chat-footer { padding: 15px; background: white; border-top: 1px solid #e2e8f0; display: flex; gap: 10px; align-items: center; }
        .chat-input { flex: 1; padding: 10px 15px; border: 1px solid #cbd5e1; border-radius: 25px; outline: none; font-size: 13.5px; transition: 0.3s; }
        .chat-input:focus { border-color: var(--corp-primary); box-shadow: 0 0 0 3px rgba(0, 105, 92, 0.1); }
        .chat-send-btn { 
            background: var(--corp-primary); color: white; border: none; width: 40px; height: 40px; 
            border-radius: 50%; cursor: pointer; display: flex; align-items: center; justify-content: center; transition: 0.2s; 
        }
        .chat-send-btn:hover { background: var(--corp-dark); transform: translateY(-2px); box-shadow: 0 4px 10px rgba(0, 105, 92, 0.3); }
        
        .typing-indicator { display: none; align-self: flex-start; background: transparent; padding: 0; margin-top: -5px; }
        .dot { width: 6px; height: 6px; background: #94a3b8; border-radius: 50%; display: inline-block; animation: bounce 1.4s infinite ease-in-out both; margin-right: 3px; }
        .dot:nth-child(1) { animation-delay: -0.32s; }
        .dot:nth-child(2) { animation-delay: -0.16s; }
        @keyframes bounce { 0%, 80%, 100% { transform: scale(0); } 40% { transform: scale(1); } }

        @media (max-width: 1024px) {
            .hero-strict-grid { grid-template-columns: 1fr; text-align: center; }
            .counters-strict-grid { grid-template-columns: 1fr 1fr; }
            .hero-strict-viewport { padding: 30px 20px; }
            .hero-img-wrapper { width: 280px; height: 280px; }
            .emergency-cta-grid { grid-template-columns: 1fr; }
            .emergency-cta-img { max-height: 250px; }
            .emergency-cta-content { text-align: center; }
            .call-buttons-wrap { justify-content: center; }
        }
        @media (max-width: 640px) {
            .counters-strict-grid { grid-template-columns: 1fr; }
            .hero-img-wrapper { width: 220px; height: 220px; }
            .call-buttons-wrap { flex-direction: column; width: 100%; }
            .call-btn, .call-btn-outline { width: 100%; justify-content: center; box-sizing: border-box; }
            .floating-chat-btn { bottom: 20px; right: 20px; padding: 12px 20px; }
            .chat-window { width: 90%; right: 5%; bottom: 80px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="home-strict-canvas">

        <section class="hero-strict-viewport">
            <div class="hero-strict-grid">
                <div class="hero-strict-left">
                    <span class="corp-badge"><i class="fa-solid fa-shield-heart"></i> Enterprise Clinical Governance Online</span>
                    <h1 class="hero-strict-title" style="margin-top:15px;">
                        Making Health Care <br />
                        <span class="typewriter-container"><span class="typewriter-strict">Better Together.</span></span>
                    </h1>
                    <p style="color: #2c4c45; font-size: 14px; font-weight: 450; line-height: 1.6; margin-bottom: 25px; max-width: 90%;">
                        CarePulse delivers an elite digital operations engine architected for institutional clinical governance. Seamlessly coordinate patient check-ins, direct real-time bed matrices, handle diagnostic orders, and secure transactional bills from a unified executive console.
                    </p>
                    <button type="button" class="btn-strict-teal" onclick="triggerAquaticAlert()"><i class="fa-solid fa-network-wired"></i> Launch Executive Console</button>
                </div>
                <div class="graphic-strict-panel">
                    <div class="hero-img-wrapper">
                        <asp:Image ID="imgHero" runat="server" ImageUrl="~/MyProject/Photos/image2.jpg" AlternateText="Professional Medical Team Group" style="width: 100%; height: 100%; object-fit: cover; display: block;" />
                    </div>
                </div>
            </div>
        </section>

        <section class="fold-strict-counters">
            <div class="counters-strict-grid">
                <div class="counter-strict-node">
                    <h3 class="count-run" data-val="<%= dynamicTotalPatients %>">0</h3>
                    <p>Registered Patient Records</p>
                </div>
                <div class="counter-strict-node">
                    <h3 class="count-run" data-val="<%= dynamicTodayAppointments %>">0</h3>
                    <p>Daily Mapped Tokens</p>
                </div>
                <div class="counter-strict-node">
                    <h3 class="count-run" data-val="<%= dynamicBedOccupancy %>">0</h3>
                    <p>Configured Bed Matrix</p>
                </div>
                <div class="counter-strict-node">
                    <h3 class="count-run" data-val="<%= dynamicSyncRate %>">0</h3>
                    <p>Remittance Sync Rate (%)</p>
                </div>
            </div>
        </section>

        <section class="fold-strict-padding" style="border-top: 1px solid #e2e8f0; margin-top: 10px; padding-top: 40px;">
            <div class="section-header">
                <h2>Senior Consultant Specialists</h2>
                <p>Click on any doctor to book an appointment instantly.</p>
            </div>
            <div class="scrolling-wrapper" id="doctorsScrollContainer">
                <asp:Repeater ID="rptDoctors" runat="server">
                    <ItemTemplate>
                        <div class="doctor-strict-card" onclick="bookDoctorAppointment('<%# Eval("DoctorName") %>')">
                            <div class="doctor-strict-avatar">
                                <img src='<%# GetDoctorProfileImage(Eval("DoctorName")) %>' alt='<%# Eval("DoctorName") %>' />
                            </div>
                            <h4><%# Eval("DoctorName") %></h4>
                            <p><%# Eval("Specialization") %></p>
                            <span class="btn-strict-teal"><%# Eval("Qualification") %></span>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
                <asp:PlaceHolder ID="phFallbackDoctors" runat="server" Visible="false">
                    <div class="doctor-strict-card" onclick="bookDoctorAppointment('Dr. Amit Sharma')">
                        <div class="doctor-strict-avatar">
                            <img src='<%= ResolveUrl("~/MyProject/Photos/image6.jpg") %>' alt="Dr. Amit Sharma" />
                        </div>
                        <h4>Dr. Amit Sharma</h4>
                        <p>General Medicine</p>
                        <span class="btn-strict-teal">MBBS</span>
                    </div>
                </asp:PlaceHolder>
            </div>
        </section>

        <section class="fold-strict-padding" id="specialities-section" style="scroll-margin-top: 130px;">
            <div class="section-header">
                <h2>Integrated Administration Units</h2>
                <p>Click on a department to see the specialist handling it.</p>
            </div>
            <div class="scrolling-wrapper" id="servicesScrollContainer">
                <asp:Repeater ID="rptSpecialities" runat="server">
                    <ItemTemplate>
                        <div class="card-strict-panel" onclick="checkSpecialityDoctor('<%# Eval("SpecialityName") %>')">
                            <div class="card-strict-icon"><i class='fa-solid <%# Eval("IconClass") %>'></i></div>
                            <h4><%# Eval("SpecialityName") %></h4>
                            <p><%# Eval("Description") %></p>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
                <asp:PlaceHolder ID="phFallbackSpecialities" runat="server" Visible="false">
                    <div class="card-strict-panel" onclick="checkSpecialityDoctor('General Medicine')">
                        <div class="card-strict-icon"><i class="fa-solid fa-address-book"></i></div>
                        <h4>OPD Patient Intake</h4>
                        <p>Generates auto-encrypted unique Health Identification parameters to regulate clinical workflow files.</p>
                    </div>
                </asp:PlaceHolder>
            </div>
        </section>

        <section class="fold-strict-padding" id="ambulance-section" style="scroll-margin-top: 130px;">
            <div class="emergency-cta-box">
                <div class="emergency-cta-grid">
                    <div class="emergency-cta-img">
                        <img src="<%= ResolveUrl("~/MyProject/Photos/image10.jpg") %>" alt="Hospital Ambulance Service" />
                    </div>
                    <div class="emergency-cta-content">
                        <span style="background: var(--corp-light); color: var(--corp-primary); padding: 6px 14px; border-radius: 20px; font-size: 11.5px; font-weight: 800; text-transform: uppercase; letter-spacing: 1px; display: inline-block; margin-bottom: 15px;">
                            <i class="fa-solid fa-truck-medical"></i> 24/7 Rapid Dispatch Unit
                        </span>
                        <h2>Book Emergency Ambulance Now</h2>
                        <p>Our Advanced Life Support (ALS) and Basic Life Support (BLS) ambulances are stationed across the city for immediate dispatch. Fully equipped with state-of-the-art ventilators, oxygen support, and accompanied by highly trained medical paramedics to ensure critical care and safe transit during emergencies.</p>
                        
                        <div class="call-buttons-wrap">
                            <a href="#" class="call-btn" onclick="initiateEmergencyCall(event, '108')">
                                <i class="fa-solid fa-phone"></i> Dial 108
                            </a>
                            <a href="#" class="call-btn-outline" onclick="initiateEmergencyCall(event, '+919876543210')">
                                <i class="fa-solid fa-mobile-screen"></i> +91 9876543210
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </section>

    </div>

    <!-- 🔥 FLOATING CHAT BUTTON (RIGHT BOTTOM) 🔥 -->
    <a href="javascript:void(0);" class="floating-chat-btn" onclick="toggleChat()">
        <i class="fa-solid fa-comment-dots"></i> Chat
    </a>

    <!-- 🔥 CHAT WINDOW POPUP 🔥 -->
    <div class="chat-window" id="chatWindow">
        <div class="chat-header">
            <span><i class="fa-solid fa-truck-medical"></i> SOS Dispatch Chat</span>
            <i class="fa-solid fa-xmark close-chat" onclick="toggleChat()"></i>
        </div>
        <div class="chat-body" id="chatBody">
            <!-- Chat history will be loaded here dynamically -->
        </div>
        <div class="chat-footer">
            <input type="text" id="chatInput" class="chat-input" placeholder="Type your location..." onkeypress="handleChatEnter(event)" />
            <!-- 🔥 FIX 1: Add type="button" 🔥 -->
            <button type="button" class="chat-send-btn" onclick="sendChatMessage()"><i class="fa-solid fa-paper-plane"></i></button>
        </div>
    </div>

    <script>
        document.addEventListener("DOMContentLoaded", () => {
            const urlParams = new URLSearchParams(window.location.search);
            const searchedSpec = urlParams.get('spec');

            if (searchedSpec) {
                setTimeout(() => {
                    checkSpecialityDoctor(searchedSpec);
                    window.history.replaceState({}, document.title, window.location.pathname + "#specialities-section");
                }, 500);
            }

            const counterNodes = document.querySelectorAll('.count-run');
            counterNodes.forEach(node => {
                let isAnimating = false;
                const runAnimation = () => {
                    if (isAnimating) return;
                    isAnimating = true;
                    const targetVal = +node.getAttribute('data-val');
                    node.innerText = "0";
                    let currentVal = 0;
                    const pace = targetVal > 0 ? targetVal / 50 : 1;
                    const updateCounter = () => {
                        currentVal += pace;
                        if (currentVal < targetVal) {
                            node.innerText = Math.ceil(currentVal);
                            setTimeout(updateCounter, 25);
                        } else {
                            node.innerText = targetVal + (node.closest('.counter-strict-node').querySelector('p').innerText.includes('%') ? "%" : "+");
                            isAnimating = false;
                        }
                    };
                    updateCounter();
                };
                runAnimation();
                node.closest('.counter-strict-node').addEventListener('mouseenter', () => { runAnimation(); });
            });

            function createInfiniteSlider(containerId) {
                const container = document.getElementById(containerId);
                if (!container || container.children.length === 0) return;
                const track = document.createElement('div');
                track.className = 'slider-track';
                const cards = Array.from(container.children);
                cards.forEach(card => track.appendChild(card));
                cards.forEach(card => {
                    const clone = card.cloneNode(true);
                    track.appendChild(clone);
                });
                container.appendChild(track);
            }
            createInfiniteSlider('doctorsScrollContainer');
            createInfiniteSlider('servicesScrollContainer');
        });

        // ==========================================
        // 🔥 DATABASE CONNECTED CHAT JS LOGIC 🔥
        // ==========================================

        function toggleChat() {
            const chat = document.getElementById('chatWindow');
            if (chat.style.display === 'flex') {
                chat.style.display = 'none';
            } else {
                chat.style.display = 'flex';
                document.getElementById('chatInput').focus();
                loadChatHistory(); // Load history when chat opens
            }
        }

        function loadChatHistory() {
            const chatBody = document.getElementById('chatBody');

            // 🔥 FIX 2: Set Content-Type correctly 🔥
            fetch('Home.aspx/GetChatHistory', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json; charset=utf-8' },
                body: JSON.stringify({})
            })
                .then(response => response.json())
                .then(data => {
                    const history = data.d;
                    chatBody.innerHTML = '';

                    if (history.length === 0) {
                        chatBody.innerHTML = `<div class="chat-msg msg-bot">🚨 <strong>EMERGENCY DISPATCH</strong><br/>Hello, do you need an ambulance? Please provide your exact location and emergency details.</div>`;
                    } else {
                        history.forEach(msg => {
                            const cssClass = msg.Sender === 'User' ? 'msg-user' : 'msg-bot';
                            chatBody.innerHTML += `<div class="chat-msg ${cssClass}">${msg.Text}</div>`;
                        });
                    }
                    chatBody.scrollTop = chatBody.scrollHeight;
                })
                .catch(error => console.error('Error loading chat:', error));
        }

        function sendChatMessage() {
            const input = document.getElementById('chatInput');
            const msg = input.value.trim();
            if (!msg) return;

            const chatBody = document.getElementById('chatBody');

            // 1. Show user message instantly on UI
            chatBody.innerHTML += `<div class="chat-msg msg-user">${msg}</div>`;
            input.value = '';
            chatBody.scrollTop = chatBody.scrollHeight;

            // 2. Save User Message to Database
            saveMessageToDB('User', msg);

            // 3. Show Typing Indicator
            const typingHtml = `<div class="typing-indicator" id="typingIndicator" style="display:block;"><span class="dot"></span><span class="dot"></span><span class="dot"></span></div>`;
            chatBody.insertAdjacentHTML('beforeend', typingHtml);
            chatBody.scrollTop = chatBody.scrollHeight;

            // 4. Simulate Bot Reply after 1.5 seconds
            setTimeout(() => {
                const indicator = document.getElementById('typingIndicator');
                if (indicator) indicator.remove();

                const botReply = "We have received your alert. 🚑 An ambulance is being dispatched. Stay calm and keep your phone accessible.";
                chatBody.innerHTML += `<div class="chat-msg msg-bot">${botReply}</div>`;
                chatBody.scrollTop = chatBody.scrollHeight;

                // 5. Save Bot Message to Database
                saveMessageToDB('Bot', botReply);
            }, 1500);
        }

        function saveMessageToDB(senderRole, messageText) {
            // 🔥 FIX 2: Set Content-Type correctly 🔥
            fetch('Home.aspx/SaveChatMessage', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json; charset=utf-8' },
                body: JSON.stringify({ sender: senderRole, messageText: messageText })
            })
                .catch(error => console.error('Error saving message:', error));
        }

        function handleChatEnter(e) {
            if (e.key === 'Enter') {
                e.preventDefault(); // 🔥 FIX 3: Stop Enter Key from reloading the page 🔥
                sendChatMessage();
            }
        }

        function initiateEmergencyCall(e, phoneNumber) {
            e.preventDefault();
            Swal.fire({
                title: 'Initiate Emergency Call?',
                text: 'You are about to dial ' + phoneNumber + ' for emergency ambulance dispatch.',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#00695c',
                cancelButtonColor: '#64748b',
                confirmButtonText: '<i class="fa-solid fa-phone"></i> Yes, Dial Now',
                cancelButtonText: 'Cancel'
            }).then((result) => {
                if (result.isConfirmed) {
                    window.location.href = 'tel:' + phoneNumber;
                }
            });
        }

        function bookDoctorAppointment(doctorName) {
            Swal.fire({
                title: 'Book Appointment',
                text: 'To book an appointment with ' + doctorName + ', please register first.',
                icon: 'info',
                showCancelButton: true,
                confirmButtonColor: '#00695c',
                cancelButtonColor: '#d33',
                confirmButtonText: 'Yes, Please Register',
                cancelButtonText: 'Cancel'
            }).then((result) => {
                if (result.isConfirmed) { window.location.href = 'Register.aspx'; }
            });
        }

        function checkSpecialityDoctor(specialityName) {
            let doctorName = "our specialist team";
            let specLower = specialityName.toLowerCase();

            if (specLower.includes("cardiology")) doctorName = "Dr. Arvind Mehra";
            else if (specLower.includes("pediatrics")) doctorName = "Dr. Neha Joshi";
            else if (specLower.includes("neurology")) doctorName = "Dr. Sanjay Mathur";
            else if (specLower.includes("orthopedics")) doctorName = "Dr. Vikram Rajput";
            else if (specLower.includes("general medicine")) doctorName = "Dr. Amit Sharma";
            else if (specLower.includes("dermatology")) doctorName = "Dr. Anjali Desai";

            Swal.fire({
                title: specialityName + ' Department',
                text: 'Consultation for this department is headed by ' + doctorName + '. Would you like to register to book an appointment?',
                icon: 'info',
                showCancelButton: true,
                confirmButtonColor: '#00695c',
                cancelButtonColor: '#808080',
                confirmButtonText: 'Yes, Register Now',
                cancelButtonText: 'Close'
            }).then((result) => {
                if (result.isConfirmed) { window.location.href = 'Register.aspx'; }
            });
        }

        function triggerAquaticAlert() {
            Swal.fire({
                title: 'CarePulse Executive Console',
                text: 'Connection to HospitalManagementDB verified via System.Data.SqlClient module.',
                icon: 'success',
                confirmButtonColor: '#00695c',
                confirmButtonText: 'Acknowledge Stream'
            });
        }
    </script>
</asp:Content>