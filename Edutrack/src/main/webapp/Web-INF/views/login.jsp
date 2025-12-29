<%-- 
    Document   : login
    Created on : 19 Dec 2025, 19.03.04
    Author     : Hann
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>Login - Edutrack</title>
  <style>
    body{
      margin:0;height:100vh;display:flex;justify-content:center;align-items:center;
      font-family:Poppins, Arial, sans-serif;
      background:url("<%= request.getContextPath() %>/assets/bg.jpg") no-repeat center center fixed;
      background-size:cover;color:white;
    }
    .overlay{position:fixed;inset:0;background:rgba(0,20,30,0.65);backdrop-filter:blur(6px);}
    .card{
      position:relative;z-index:2;width:380px;padding:35px;text-align:center;
      background:rgba(134,229,246,0.35);border-radius:22px;
      border:1px solid rgba(190,255,255,0.6);
      backdrop-filter:blur(18px);
      box-shadow:0 0 35px rgba(0,255,255,0.7);
    }
    h2{margin:0 0 10px;font-size:28px;text-shadow:0 0 18px rgba(0,255,255,0.8);}
    .muted{opacity:.9;margin:0 0 18px;}
    .error{background:rgba(255,70,70,.18);border:1px solid rgba(255,120,120,.5);
      padding:10px;border-radius:12px;margin:12px 0;}
    .field{margin-top:12px;text-align:left;}
    label{display:block;margin:0 0 6px;font-weight:600;}
    input{
      width:100%;padding:12px 14px;border-radius:14px;border:1px solid rgba(190,255,255,0.45);
      background:rgba(0,20,30,0.35);color:white;outline:none;
    }
    input:focus{box-shadow:0 0 18px rgba(0,255,255,.5);border-color:rgba(190,255,255,0.8);}
    button{
      width:100%;margin-top:16px;padding:14px;border:0;border-radius:14px;
      background:linear-gradient(90deg,#00ffe0,#00c3ff);
      color:#00363b;font-weight:800;cursor:pointer;
      box-shadow:0 0 22px rgba(0,255,255,0.9);transition:.25s;
    }
    button:hover{transform:scale(1.03);}
    a{color:#b9ffff;text-decoration:none;font-weight:700;}
    a:hover{text-decoration:underline;}
    .footer{margin-top:14px;opacity:.95;}
  </style>
</head>
<body>
  <div class="overlay"></div>
  <div class="card">
    <h2>Login Edutrack</h2>
    <p class="muted">Masuk untuk akses dashboard kamu</p>

    <% String err = (String) request.getAttribute("error"); %>
    <% if (err != null) { %>
      <div class="error"><%= err %></div>
    <% } %>

  <form method="post" action="<%= request.getContextPath() %>/login">
  NIM: <input name="nim" required><br><br>
  Password: <input type="password" name="password" required><br><br>
  <button type="submit">Login</button>
</form>

    <div class="footer">
      Belum punya akun? <a href="<%= request.getContextPath() %>/register">Register</a>
    </div>
  </div>
</body>
</html>
