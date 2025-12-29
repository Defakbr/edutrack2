<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>Tambah Jadwal - Edutrack</title>
  <style>
    body{
      margin:0;height:100vh;display:flex;justify-content:center;align-items:center;
      font-family:Poppins, Arial, sans-serif;
      background:url("<%= request.getContextPath() %>/assets/bg.jpg") no-repeat center center fixed;
      background-size:cover;color:white;
    }
    .overlay{position:fixed;inset:0;background:rgba(0,20,30,0.65);backdrop-filter:blur(6px);}
    .card{
      position:relative;z-index:2;width:420px;padding:35px;text-align:center;
      background:rgba(134,229,246,0.35);border-radius:22px;border:1px solid rgba(190,255,255,0.6);
      backdrop-filter:blur(18px);box-shadow:0 0 35px rgba(0,255,255,0.7);
    }
    h2{margin:0 0 10px;font-size:28px;text-shadow:0 0 18px rgba(0,255,255,0.8);}
    .field{margin-top:12px;text-align:left;}
    label{display:block;margin:0 0 6px;font-weight:600;}
    input{
      width:100%;padding:12px 14px;border-radius:14px;border:1px solid rgba(190,255,255,0.45);
      background:rgba(0,20,30,0.35);color:white;outline:none;
    }
    input:focus{box-shadow:0 0 18px rgba(0,255,255,.5);border-color:rgba(190,255,255,0.8);}
    .btn, button{
      display:inline-block;width:100%;margin-top:14px;padding:14px;border:0;border-radius:14px;
      background:linear-gradient(90deg,#00ffe0,#00c3ff);
      color:#00363b;font-weight:800;text-decoration:none;cursor:pointer;
      box-shadow:0 0 22px rgba(0,255,255,0.9);transition:.25s;
    }
    button:hover,.btn:hover{transform:scale(1.03);}
    .link{margin-top:12px;}
    .link a{color:#b9ffff;text-decoration:none;font-weight:800;}
    .link a:hover{text-decoration:underline;}
  </style>
</head>
<body>
  <div class="overlay"></div>
  <div class="card">
    <h2>Tambah Jadwal</h2>

    <form method="post" action="<%= request.getContextPath() %>/jadwal">
      <div class="field">
        <label>Mata Kuliah</label>
        <input name="mataKuliah" required>
      </div>
      <div class="field">
        <label>Hari</label>
        <input name="hari" placeholder="Senin / Selasa ..." required>
      </div>
      <div class="field">
        <label>Jam</label>
        <input name="jam" placeholder="08:00 - 10:00" required>
      </div>
      <button type="submit">Simpan</button>
    </form>

    <div class="link">
      <a href="<%= request.getContextPath() %>/jadwal">Kembali</a>
    </div>
  </div>
</body>
</html>
