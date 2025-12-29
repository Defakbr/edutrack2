<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.mycompany.edutrack.model.Jadwal" %>
<!DOCTYPE html>
<html>
<head>
    <title>Jadwal Mahasiswa - Edutrack</title>
    <style>
    body{margin:0;height:100vh;display:flex;justify-content:center;align-items:center;font-family:Poppins,Arial,sans-serif;
        background:url("<%= request.getContextPath() %>/assets/bg.jpg") no-repeat center center fixed;background-size:cover;color:white;}
    .overlay{position:fixed;inset:0;background:rgba(0,20,30,0.65);backdrop-filter:blur(6px);z-index:1;}
    .card{position:relative;z-index:2;width:980px;max-width:94vw;padding:26px;
        background:rgba(134,229,246,0.35);border-radius:22px;border:1px solid rgba(190,255,255,0.6);
        backdrop-filter:blur(18px);box-shadow:0 0 35px rgba(0,255,255,0.7);}
    h2{margin:0;text-align:center;font-size:32px;font-weight:900;text-shadow:0 0 18px rgba(0,255,255,0.8);}
    .sub{margin:8px 0 14px;text-align:center;opacity:.9;font-weight:600;}
    .menu{display:flex;gap:12px;justify-content:center;flex-wrap:wrap;margin:10px 0 18px;}
    .menu a{display:inline-block;padding:10px 16px;border-radius:14px;background:linear-gradient(90deg,#00ffe0,#00c3ff);
        color:#00363b;font-weight:900;text-decoration:none;box-shadow:0 0 18px rgba(0,255,255,0.8);transition:.25s;}
    .menu a:hover{transform:scale(1.04);}

    .form-row{display:grid;grid-template-columns:1fr 1fr 1fr 1fr;gap:12px;margin:10px 0 14px;}
    input{width:100%;padding:12px 14px;border-radius:14px;border:1px solid rgba(190,255,255,0.6);
        outline:none;background:rgba(0,30,40,0.25);color:white;box-sizing:border-box;}
    .btn{padding:12px 18px;border-radius:14px;border:none;cursor:pointer;
        background:linear-gradient(90deg,#00ffe0,#00c3ff);color:#00363b;font-weight:900;
        box-shadow:0 0 18px rgba(0,255,255,0.9);transition:.25s;}
    .btn:hover{transform:scale(1.03);}
    .btn-secondary{background:rgba(0,30,40,0.20);border:1px solid rgba(190,255,255,0.35);color:white;box-shadow:none;}
    .btn-danger{background:rgba(255,60,60,0.25);border:1px solid rgba(255,120,120,0.55);color:white;box-shadow:none;}

    table{width:100%;border-collapse:collapse;overflow:hidden;border-radius:16px;background:rgba(0,20,30,0.35);}
    th,td{padding:12px;border-bottom:1px solid rgba(190,255,255,0.25);}
    th{background:rgba(0,255,255,0.12);font-weight:900;}
    .pill{display:inline-block;padding:7px 12px;border-radius:999px;font-weight:900;
        background:rgba(0,255,255,0.18);border:1px solid rgba(190,255,255,0.35);}
    .aksi{display:flex;gap:8px;flex-wrap:wrap;}
    .err{margin:10px 0;padding:10px 14px;border-radius:14px;background:rgba(255,60,60,0.18);
        border:1px solid rgba(255,120,120,0.5);text-align:center;font-weight:800;}
    @media(max-width:900px){.form-row{grid-template-columns:1fr;}}
    </style>
</head>

<body>
<div class="overlay"></div>

<%
    String err = (String) request.getAttribute("error");
    Jadwal edit = (Jadwal) request.getAttribute("editJadwal");
    boolean isEdit = (edit != null);

    List<Jadwal> list = (List<Jadwal>) request.getAttribute("listJadwal");
    if (list == null) list = new ArrayList<>();
%>

<div class="card">
    <h2>Jadwal Mahasiswa</h2>
    <div class="sub">Tambah jadwal dan tandai selesai</div>

    <div class="menu">
        <a href="<%= request.getContextPath() %>/dashboard">Dashboard</a>
        <a href="<%= request.getContextPath() %>/target">Target Nilai</a>
        <a href="<%= request.getContextPath() %>/progres">Laporan Progres</a>
        <a href="<%= request.getContextPath() %>/logout">Logout</a>
    </div>

    <% if (err != null) { %><div class="err"><%= err %></div><% } %>

    <!-- FORM ADD / EDIT -->
    <form method="post" action="<%= request.getContextPath() %>/jadwal">
        <input type="hidden" name="action" value="<%= isEdit ? "update" : "add" %>">
        <% if (isEdit) { %>
            <input type="hidden" name="idJadwal" value="<%= edit.getIdJadwal() %>">
        <% } %>

        <div class="form-row">
            <input name="mataKuliah" placeholder="Mata Kuliah"
                   value="<%= isEdit ? edit.getMataKuliah() : "" %>" required>

            <input name="hari" placeholder="Hari (Senin, Selasa...)"
                   value="<%= isEdit ? edit.getHari() : "" %>" required>

            <input name="waktu" placeholder="Waktu (08:00 - 10:00)"
                   value="<%= isEdit ? edit.getWaktu() : "" %>" required>

            <input name="durasiJam" placeholder="Durasi (jam) contoh: 2"
                   value="<%= isEdit ? edit.getDurasiJam() : "" %>" required>
        </div>

        <div style="display:flex;gap:10px;justify-content:center;flex-wrap:wrap;">
            <button class="btn" type="submit"><%= isEdit ? "Simpan Perubahan" : "Tambah" %></button>
            <% if (isEdit) { %>
                <a class="btn btn-secondary" href="<%= request.getContextPath() %>/jadwal" style="text-decoration:none;display:inline-block;">Batal</a>
            <% } %>
        </div>
    </form>

    <div style="height:16px;"></div>

    <!-- TABLE -->
    <table>
        <tr>
            <th>Mata Kuliah</th>
            <th>Hari</th>
            <th>Waktu</th>
            <th>Durasi</th>
            <th>Status</th>
            <th>Aksi</th>
        </tr>

        <% if (list.isEmpty()) { %>
            <tr><td colspan="6">Belum ada jadwal.</td></tr>
        <% } else {
            for (Jadwal j : list) { %>

            <tr>
                <td><%= j.getMataKuliah() %></td>
                <td><%= j.getHari() %></td>
                <td><%= j.getWaktu() %></td>
                <td><%= String.format("%.1f", j.getDurasiJam()) %> jam</td>
                <td>
                    <span class="pill"><%= j.isSelesai() ? "Selesai" : "Belum" %></span>
                </td>
                <td>
                    <div class="aksi">
                        <a class="btn btn-secondary" style="text-decoration:none;"
                           href="<%= request.getContextPath() %>/jadwal?edit=<%= j.getIdJadwal() %>">Edit</a>

                        <a class="btn btn-danger" style="text-decoration:none;"
                           onclick="return confirm('Yakin mau hapus jadwal ini?')"
                           href="<%= request.getContextPath() %>/jadwal?delete=<%= j.getIdJadwal() %>">Hapus</a>

                        <% if (!j.isSelesai()) { %>
                            <a class="btn" style="text-decoration:none;"
                               href="<%= request.getContextPath() %>/jadwal?done=<%= j.getIdJadwal() %>">Tandai Selesai</a>
                        <% } %>
                    </div>
                </td>
            </tr>

        <%  } } %>
    </table>
</div>

</body>
</html>
