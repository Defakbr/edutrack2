<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.mycompany.edutrack.model.Mahasiswa" %>
<!DOCTYPE html>
<html>
<head>
  <title>Dashboard - Edutrack</title>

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

    .wrap{
      position:relative;
      z-index:2;
      width:420px;
      max-width:92vw;
    }

    .card{
      padding:26px 22px;
      background:rgba(134,229,246,0.20);
      border-radius:26px;
      border:1px solid rgba(190,255,255,0.45);
      backdrop-filter:blur(18px);
      box-shadow:0 0 40px rgba(0,255,255,0.45);
    }

    .title{
      text-align:center;
      margin:0 0 6px;
      font-size:28px;
      text-shadow:0 0 18px rgba(0,255,255,0.8);
      font-weight:900;
    }
    .subtitle{
      text-align:center;
      margin:0 0 18px;
      opacity:.9;
      font-size:13px;
    }
    .who{
      text-align:center;
      margin:0 0 18px;
      font-weight:700;
      opacity:.95;
    }

    /* tombol menu seperti gambar */
    .menu{
      display:flex;
      flex-direction:column;
      gap:14px;
    }

    .menu a{
      display:flex;
      align-items:center;
      justify-content:center;
      gap:10px;

      padding:16px 18px;
      border-radius:18px;

      background:linear-gradient(90deg,#00ffe0,#00c3ff);
      color:#00363b;
      font-weight:900;
      text-decoration:none;

      box-shadow:
        0 0 24px rgba(0,255,255,0.95),
        0 10px 22px rgba(0,0,0,0.25);

      transition:.25s;
      position:relative;
      overflow:hidden;
    }

    .menu a::after{
      content:"";
      position:absolute;
      inset:-40px;
      background:radial-gradient(circle at 20% 30%, rgba(255,255,255,0.45), rgba(255,255,255,0) 60%);
      transform:rotate(8deg);
      opacity:.55;
      pointer-events:none;
    }

    .menu a:hover{
      transform:scale(1.03);
    }

    .icon{
      width:28px;
      height:28px;
      display:flex;
      align-items:center;
      justify-content:center;
      font-size:18px;
      filter: drop-shadow(0 0 10px rgba(0,255,255,0.55));
    }

    .err{
      margin:0 0 14px;
      padding:10px 14px;
      border-radius:14px;
      background:rgba(255,60,60,0.18);
      border:1px solid rgba(255,120,120,0.5);
      text-align:center;
      font-weight:700;
    }

    .hint{
      margin-top:14px;
      text-align:center;
      opacity:.85;
      font-size:12px;
    }
  </style>
</head>

<body>
<div class="overlay"></div>

<%
  Mahasiswa u = (Mahasiswa) session.getAttribute("user");
  String err = (String) request.getAttribute("error");
%>

<div class="wrap">
  <div class="card">
    <h2 class="title">Edutrack</h2>
    <p class="subtitle">Dashboard Menu</p>

    <div class="who">
      NIM: <%= (u != null ? u.getNim() : "-") %> •
      Jurusan: <%= (u != null ? u.getJurusan() : "-") %>
    </div>

    <% if (err != null) { %>
      <div class="err"><%= err %></div>
    <% } %>

    <div class="menu">
      <a href="<%= request.getContextPath() %>/jadwal?add=1">
        <span class="icon">🗓️</span> Tambah Jadwal Belajar
      </a>

      <a href="<%= request.getContextPath() %>/jadwal">
        <span class="icon">✅</span> Jadwal &amp; Tandai Selesai
      </a>

      <a href="<%= request.getContextPath() %>/target">
        <span class="icon">🎯</span> Target Nilai
      </a>

      <!-- Update nilai dilakukan per mata kuliah di halaman target -->
      <a href="<%= request.getContextPath() %>/target">
        <span class="icon">📝</span> Update Nilai Saat Ini
      </a>

      <a href="<%= request.getContextPath() %>/progres">
        <span class="icon">📊</span> Laporan Progres
      </a>

      <a href="<%= request.getContextPath() %>/logout">
        <span class="icon">🚪</span> Logout
      </a>
    </div>

    <div class="hint">Edutrack 2025.</div>
  </div>
</div>

</body>
</html>
