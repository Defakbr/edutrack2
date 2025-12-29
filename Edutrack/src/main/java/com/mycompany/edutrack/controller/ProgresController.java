package com.mycompany.edutrack.controller;

import com.mycompany.edutrack.dao.JadwalDAO;
import com.mycompany.edutrack.dao.TargetDAO;
import com.mycompany.edutrack.model.Jadwal;
import com.mycompany.edutrack.model.Mahasiswa;
import com.mycompany.edutrack.model.Planner;
import com.mycompany.edutrack.model.Target;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/progres")
public class ProgresController extends HttpServlet {

    private final JadwalDAO jadwalDAO = new JadwalDAO();
    private final TargetDAO targetDAO = new TargetDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Mahasiswa m = (Mahasiswa) req.getSession().getAttribute("user");

        try {
            Planner p = new Planner();

            // ambil dari DB
            List<Jadwal> jadwalList = jadwalDAO.getByMahasiswa(m.getId());
            for (Jadwal j : jadwalList) {
                p.tambahJadwal(j);
            }

            List<Target> targetList = targetDAO.getByMahasiswa(m.getId());
            for (Target t : targetList) {
                p.tambahTarget(t);
            }

            req.setAttribute("report", p.generateReport());
            req.getRequestDispatcher("/WEB-INF/views/laporanProgres.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("report", "Gagal generate report: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/laporanProgres.jsp").forward(req, resp);
        }
    }
}
