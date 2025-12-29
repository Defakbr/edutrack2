<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Laporan Progres - Edutrack</title>
    <style>
    body{
        margin:0;height:100vh;display:flex;justify-content:center;align-items:center;
        font-family:Poppins, Arial, sans-serif;
        background: url("<%= request.getContextPath() %>/assets/bg.jpg") no-repeat center center fixed;
        background-size:cover;color:white;
    }
    .overlay{position:fixed;inset:0;background:rgba(0,20,30,0.65);backdrop-filter:blur(6px);z-index:1;}

    .card{
        position:relative;z-index:2;
        width:980px;max-width:92vw;
        padding:30px;
        background:rgba(134,229,246,0.35);
        border-radius:22px;border:1px solid rgba(190,255,255,0.6);
        backdrop-filter:blur(18px);
        box-shadow:0 0 35px rgba(0,255,255,0.7);
    }
    .title{
        margin:0;
        font-size:34px;
        font-weight:900;
        text-align:center;
        text-shadow:0 0 18px rgba(0,255,255,0.8);
    }
    .sub{
        margin:8px 0 18px;
        text-align:center;
        opacity:.9;
        font-weight:600;
    }

    .menu{
        display:flex;gap:12px;justify-content:center;flex-wrap:wrap;
        margin:12px 0 22px;
    }
    .menu a{
        display:inline-block;
        padding:10px 16px;border-radius:14px;
        background:linear-gradient(90deg,#00ffe0,#00c3ff);
        color:#00363b;font-weight:900;text-decoration:none;
        box-shadow:0 0 18px rgba(0,255,255,0.8);
        transition:.25s;
    }
    .menu a:hover{transform:scale(1.04);}

    .grid{
        display:grid;
        grid-template-columns: 1fr 1fr;
        gap:16px;
        margin-bottom:16px;
    }
    .box{
        padding:16px 16px;
        border-radius:18px;
        background:rgba(0,20,30,0.35);
        border:1px solid rgba(190,255,255,0.25);
    }
    .box h3{
        margin:0 0 10px;
        font-size:18px;
        font-weight:900;
        text-shadow:0 0 14px rgba(0,255,255,0.6);
    }
    .badge{
        display:inline-block;
        padding:6px 10px;
        border-radius:999px;
        font-weight:900;
        background:rgba(0,255,255,0.18);
        border:1px solid rgba(190,255,255,0.35);
        margin-left:8px;
        font-size:12px;
    }

    .lines{
        margin:0;
        padding:0;
        list-style:none;
        display:flex;
        flex-direction:column;
        gap:10px;
    }
    .line{
        padding:12px 12px;
        border-radius:14px;
        background:rgba(0,30,40,0.22);
        border:1px solid rgba(190,255,255,0.18);
    }
    .line .top{
        display:flex;
        justify-content:space-between;
        gap:12px;
        flex-wrap:wrap;
        font-weight:900;
    }
    .muted{
        opacity:.9;
        font-weight:600;
    }
    .note{
        margin-top:8px;
        opacity:.95;
        font-weight:700;
    }

    /* panel report mentah (kalau kamu masih butuh) */
    details{
        margin-top:14px;
        border-radius:16px;
        overflow:hidden;
        border:1px solid rgba(190,255,255,0.25);
        background:rgba(0,20,30,0.28);
    }
    summary{
        cursor:pointer;
        padding:12px 14px;
        font-weight:900;
        background:rgba(0,255,255,0.10);
    }
    pre{
        margin:0;
        padding:16px;
        white-space:pre-wrap;
        word-wrap:break-word;
        font-family:Consolas, monospace;
        font-size:13px;
        line-height:1.55;
    }

    @media (max-width: 860px){
        .grid{grid-template-columns:1fr;}
    }
    </style>
</head>
<body>
<div class="overlay"></div>

<%
    String report = (String) request.getAttribute("report");
    if (report == null) report = "";

    // Ambil total jam (kalau format report kamu "Total Jam Belajar: x")
    String totalJam = "-";
    try {
        int idx = report.indexOf("Total Jam Belajar:");
        if (idx >= 0) {
            int start = idx + "Total Jam Belajar:".length();
            int end = report.indexOf("\n", start);
            if (end == -1) end = report.length();
            totalJam = report.substring(start, end).trim();
        }
    } catch(Exception e){}

    // Ambil baris Jadwal (setelah "Jadwal:" sampai sebelum "Target Nilai:")
    java.util.List<String> jadwalLines = new java.util.ArrayList<>();
    java.util.List<String> targetLines = new java.util.ArrayList<>();
    try {
        int jIdx = report.indexOf("Jadwal:");
        int tIdx = report.indexOf("Target Nilai:");
        if (jIdx >= 0) {
            int jStart = jIdx + "Jadwal:".length();
            int jEnd = (tIdx >= 0 ? tIdx : report.length());
            String jBlock = report.substring(jStart, jEnd);
            for (String line : jBlock.split("\n")) {
                line = line.trim();
                if (line.startsWith("-")) jadwalLines.add(line.substring(1).trim());
            }
        }
        if (tIdx >= 0) {
            int tStart = tIdx + "Target Nilai:".length();
            String tBlock = report.substring(tStart);
            for (String line : tBlock.split("\n")) {
                line = line.trim();
                if (line.startsWith("-")) targetLines.add(line.substring(1).trim());
            }
        }
    } catch(Exception e){}
%>

<div class="card">
    <div class="title">Laporan Progres</div>
    <div class="sub">Ringkasan jadwal dan target nilai kamu</div>

    <div class="menu">
        <a href="<%= request.getContextPath() %>/dashboard">Dashboard</a>
        <a href="<%= request.getContextPath() %>/jadwal">Jadwal</a>
        <a href="<%= request.getContextPath() %>/target">Target Nilai</a>
        <a href="<%= request.getContextPath() %>/logout">Logout</a>
    </div>

    <div class="grid">
        <div class="box">
            <h3>Ringkasan <span class="badge">EDUTRACK</span></h3>
            <div class="muted">Total Jam Belajar</div>
            <div style="font-size:34px;font-weight:900;text-shadow:0 0 16px rgba(0,255,255,0.6);margin-top:6px;">
                <%= totalJam %>
            </div>
            <div class="note">Konsisten sedikit demi sedikit, target pasti tercapai ✨</div>
        </div>

        <div class="box">
            <h3>Status Cepat</h3>
            <div class="muted">Jumlah Jadwal</div>
            <div style="font-size:26px;font-weight:900;margin:6px 0 12px;">
                <%= jadwalLines.size() %> item
            </div>

            <div class="muted">Jumlah Target</div>
            <div style="font-size:26px;font-weight:900;margin-top:6px;">
                <%= targetLines.size() %> item
            </div>
        </div>
    </div>

    <div class="grid">
        <div class="box">
            <h3>Jadwal</h3>
            <ul class="lines">
                <%
                    if (jadwalLines.isEmpty()) {
                %>
                    <li class="line">Belum ada jadwal.</li>
                <%
                    } else {
                        for (String s : jadwalLines) {
                %>
                    <li class="line">
                        <div class="top">
                            <span>📚 <%= s %></span>
                        </div>
                    </li>
                <%
                        }
                    }
                %>
            </ul>
        </div>

        <div class="box">
            <h3>Target Nilai</h3>
            <ul class="lines">
                <%
                    if (targetLines.isEmpty()) {
                %>
                    <li class="line">Belum ada target.</li>
                <%
                    } else {
                        for (String s : targetLines) {
                %>
                    <li class="line">
                        <div class="top">
                            <span>🎯 <%= s %></span>
                        </div>
                    </li>
                <%
                        }
                    }
                %>
            </ul>
        </div>
    </div>

    <details>
        <summary>Lihat report versi teks (opsional)</summary>
        <pre><%= report %></pre>
    </details>
</div>

</body>
</html>
