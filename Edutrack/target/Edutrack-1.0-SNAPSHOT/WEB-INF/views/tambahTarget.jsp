<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Tambah Target - Edutrack</title>

    <style>
    body{
        margin:0;height:100vh;display:flex;justify-content:center;align-items:center;
        font-family:Poppins, Arial, sans-serif;
        background: url("<%= request.getContextPath() %>/assets/bg.jpg") no-repeat center center fixed;
        background-size:cover;color:white;
    }
    .overlay{position:fixed;inset:0;background:rgba(0,20,30,0.65);backdrop-filter:blur(6px);z-index:1;}
    .card{
        position:relative;z-index:2;width:420px;max-width:92vw;padding:35px;text-align:center;
        background:rgba(134,229,246,0.35);border-radius:22px;border:1px solid rgba(190,255,255,0.6);
        backdrop-filter:blur(18px);box-shadow:0 0 35px rgba(0,255,255,0.7);
    }
    .card h2{margin:0 0 8px;font-size:28px;text-shadow:0 0 18px rgba(0,255,255,0.8);}
    .subtitle{margin:0 0 18px;opacity:.9;font-size:14px;}
    .field{text-align:left;margin-top:14px;font-weight:700;}
    input{
        width:100%;margin-top:8px;padding:12px 14px;border-radius:14px;
        border:1px solid rgba(190,255,255,0.6);outline:none;background:rgba(0,30,40,0.25);
        color:white;box-sizing:border-box;
    }
    .btn{
        width:100%;margin-top:18px;padding:14px;border-radius:14px;border:none;
        background:linear-gradient(90deg,#00ffe0,#00c3ff);color:#00363b;font-weight:800;
        cursor:pointer;box-shadow:0 0 22px rgba(0,255,255,0.9);transition:.25s;
    }
    .btn:hover{transform:scale(1.03);}
    .link{margin-top:14px;opacity:.9;font-weight:600;}
    .link a{color:#00ffe0;text-decoration:none;font-weight:800;}
    .link a:hover{text-decoration:underline;}
    .err{
        margin:10px 0 0;padding:10px 14px;border-radius:14px;
        background:rgba(255,60,60,0.18);border:1px solid rgba(255,120,120,0.5);font-weight:700;
    }
    </style>
</head>
<body>
<div class="overlay"></div>

<div class="card">
    <h2>Tambah Target</h2>
    <p class="subtitle">Isi target nilai untuk 1 mata kuliah</p>

    <% String err = (String) request.getAttribute("error"); %>
    <% if (err != null) { %><div class="err"><%= err %></div><% } %>

    <form method="post" action="<%= request.getContextPath() %>/target">
        <input type="hidden" name="action" value="add">

        <div class="field">Mata Kuliah</div>
        <input name="mataKuliah" placeholder="contoh: Pemrograman Web" required>

        <div class="field">Nilai Target</div>
        <input name="nilaiTarget" placeholder="contoh: 85" required>

        <button class="btn" type="submit">Simpan Target</button>
    </form>

    <div class="link">
        <a href="<%= request.getContextPath() %>/target">Kembali</a>
        &nbsp;|&nbsp;
        <a href="<%= request.getContextPath() %>/dashboard">Dashboard</a>
    </div>
</div>
</body>
</html>
