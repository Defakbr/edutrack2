package com.mycompany.edutrack.controller;

import com.mycompany.edutrack.dao.JadwalDAO;
import com.mycompany.edutrack.model.Jadwal;
import com.mycompany.edutrack.model.Mahasiswa;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/jadwal")
public class JadwalController extends HttpServlet {

    private final JadwalDAO dao = new JadwalDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Mahasiswa m = (Mahasiswa) req.getSession().getAttribute("user");

        try {
            // HAPUS
            String del = req.getParameter("delete");
            if (del != null) {
                int id = Integer.parseInt(del);
                dao.delete(m.getId(), id);
                resp.sendRedirect(req.getContextPath() + "/jadwal");
                return;
            }

            // EDIT (ambil data jadwal by id → isi form)
            String edit = req.getParameter("edit");
            if (edit != null) {
                int id = Integer.parseInt(edit);
                Jadwal j = dao.getById(m.getId(), id);
                req.setAttribute("editJadwal", j);
            }

            // TANDAI SELESAI
            String done = req.getParameter("done");
            if (done != null) {
                int id = Integer.parseInt(done);
                dao.tandaiSelesai(m.getId(), id);
                resp.sendRedirect(req.getContextPath() + "/jadwal");
                return;
            }

            req.setAttribute("listJadwal", dao.getByMahasiswa(m.getId()));
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Gagal memproses jadwal: " + e.getMessage());
        }

        req.getRequestDispatcher("/WEB-INF/views/jadwalMahasiswa.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Mahasiswa m = (Mahasiswa) req.getSession().getAttribute("user");
        String action = req.getParameter("action");

        try {
            if ("add".equals(action)) {
                Jadwal j = new Jadwal();
                j.setMataKuliah(req.getParameter("mataKuliah"));
                j.setHari(req.getParameter("hari"));
                j.setWaktu(req.getParameter("waktu"));
                j.setDurasiJam(Double.parseDouble(req.getParameter("durasiJam")));
                dao.insert(m.getId(), j);
                resp.sendRedirect(req.getContextPath() + "/jadwal");
                return;
            }

            if ("update".equals(action)) {
                Jadwal j = new Jadwal();
                j.setIdJadwal(Integer.parseInt(req.getParameter("idJadwal")));
                j.setMataKuliah(req.getParameter("mataKuliah"));
                j.setHari(req.getParameter("hari"));
                j.setWaktu(req.getParameter("waktu"));
                j.setDurasiJam(Double.parseDouble(req.getParameter("durasiJam")));
                dao.update(m.getId(), j);
                resp.sendRedirect(req.getContextPath() + "/jadwal");
                return;
            }

            resp.sendRedirect(req.getContextPath() + "/jadwal");

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Gagal simpan jadwal: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/jadwalMahasiswa.jsp").forward(req, resp);
        }
    }
}
