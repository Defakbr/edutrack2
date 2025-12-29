<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.mycompany.edutrack.model.Target" %>
<!DOCTYPE html>
<html>
<head>
    <title>Target Nilai - Edutrack</title>

    <style>
    body{
        margin:0;
        height:100vh;
        display:flex;
        justify-content:center;
        align-items:center;
        font-family:Poppins, Arial, sans-serif;
        background: url("<%= request.getContextPath() %>/assets/bg.jpg")
                    no-repeat center center fixed;
        background-size:cover;
        color:white;
    }
    .overlay{
        position:fixed;
        inset:0;
        background:rgba(0,20,30,0.65);
        backdrop-filter:blur(6px);
        z-index:1;
    }
    .card{
        position:relative;
        z-index:2;
        width:920px;
        max-width:92vw;
        padding:30px;
        background:rgba(134,229,246,0.35);
        border-radius:22px;
        border:1px solid rgba(190,255,255,0.6);
        backdrop-filter:blur(18px);
        box-shadow:0 0 35px rgba(0,255,255,0.7);
    }
    .card h2{
        margin:0 0 8px;
        font-size:28px;
        text-shadow:0 0 18px rgba(0,255,255,0.8);
        text-align:center;
    }
    .sub{
        text-align:center;
        margin:0 0 18px;
        opacity:.9;
    }
    .menu{
        display:flex;
        gap:10px;
        justify-content:center;
        margin-bottom:14px;
        flex-wrap:wrap;
    }
    .menu a{
        display:inline-block;
        padding:10px 14px;
        border-radius:14px;
        background:linear-gradient(90deg,#00ffe0,#00c3ff);
        color:#00363b;
        font-weight:800;
        text-decoration:none;
        box-shadow:0 0 18px rgba(0,255,255,0.75);
        transition:.25s;
    }
    .menu a:hover{ transform:scale(1.04); }

    table{
        width:100%;
        border-collapse:collapse;
        overflow:hidden;
        border-radius:16px;
        background:rgba(0,20,30,0.35);
    }
    th, td{
        padding:12px;
        border-bottom:1px solid rgba(190,255,255,0.25);
        text-align:left;
    }
    th{
        background:rgba(0,255,255,0.12);
        font-weight:800;
    }
    .badge{
        padding:6px 10px;
        border-radius:999px;
        font-weight:800;
        display:inline-block;
        background:rgba(0,255,255,0.18);
        border:1px solid rgba(190,255,255,0.35);
    }
    .btn-link{
        display:inline-block;
        padding:8px 12px;
        border-radius:12px;
        background:linear-gradient(90deg,#00ffe0,#00c3ff);
        color:#00363b;
        font-weight:800;
        text-decoration:none;
        box-shadow:0 0 14px rgba(0,255,255,0.75);
        transition:.25s;
    }
    .btn-link:hover{ transform:scale(1.04); }

    .err{
        margin:10px auto 16px;
        max-width:820px;
        padding:10px 14px;
        border-radius:14px;
        background:rgba(255,60,60,0.18);
        border:1px solid rgba(255,120,120,0.5);
        text-align:center;
        font-weight:700;
    }
    </style>
</head>

<body>
<div class="overlay"></div>

<div class="card">
    <h2>Target Nilai</h2>
    <p class="sub">Target nilai per mata kuliah</p>

    <div class="menu">
        <a href="<%= request.getContextPath() %>/dashboard">Dashboard</a>
        <a href="<%= request.getContextPath() %>/target?add=1">Tambah Target</a>
        <a href="<%= request.getContextPath() %>/logout">Logout</a>
    </div>

    <% String err = (String) request.getAttribute("error"); %>
    <% if (err != null) { %>
        <div class="err"><%= err %></div>
    <% } %>

    <table>
        <tr>
            <th>Mata Kuliah</th>
            <th>Target</th>
            <th>Nilai Saat Ini</th>
            <th>Progress</th>
            <th>Aksi</th>
        </tr>

        <%
            List<Target> list = (List<Target>) request.getAttribute("listTarget");
            if (list == null || list.isEmpty()) {
        %>
            <tr><td colspan="5">Belum ada target.</td></tr>
        <%
            } else {
                for (Target t : list) {
                    double prog = t.hitungProgress();
        %>
            <tr>
                <td><%= t.getMataKuliah() %></td>
                <td><%= t.getNilaiTarget() %></td>
                <td><%= t.getNilaiSaatIni() %></td>
                <td><span class="badge"><%= String.format("%.2f", prog) %>%</span></td>
                <td>
                    <a class="btn-link" href="<%= request.getContextPath() %>/target?edit=<%= t.getIdTarget() %>">
                        Update Nilai
                    </a>
                </td>
            </tr>
        <%
                }
            }
        %>
    </table>
</div>
</body>
</html>
