package com.mycompany.edutrack.controller;

import com.mycompany.edutrack.dao.TargetDAO;
import com.mycompany.edutrack.model.Mahasiswa;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/target")
public class TargetController extends HttpServlet {

    private final TargetDAO dao = new TargetDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Mahasiswa m = (Mahasiswa) req.getSession().getAttribute("user");

        if ("1".equals(req.getParameter("add"))) {
            req.getRequestDispatcher("/WEB-INF/views/tambahTarget.jsp").forward(req, resp);
            return;
        }

        String edit = req.getParameter("edit");
        if (edit != null) {
            req.setAttribute("idTarget", edit);
            req.getRequestDispatcher("/WEB-INF/views/updateNilai.jsp").forward(req, resp);
            return;
        }

        try {
            req.setAttribute("listTarget", dao.getByMahasiswa(m.getId()));
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Gagal load target: " + e.getMessage());
        }

        req.getRequestDispatcher("/WEB-INF/views/targetNilai.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Mahasiswa m = (Mahasiswa) req.getSession().getAttribute("user");
        String action = req.getParameter("action");
        String from = req.getParameter("from"); // optional: dashboard

        try {
            if ("add".equals(action)) {
                String mataKuliah = req.getParameter("mataKuliah");
                double nilaiTarget = Double.parseDouble(req.getParameter("nilaiTarget"));

                dao.insert(m.getId(), mataKuliah.trim(), nilaiTarget);

                if ("dashboard".equals(from)) resp.sendRedirect(req.getContextPath() + "/dashboard");
                else resp.sendRedirect(req.getContextPath() + "/target");
                return;
            }

            if ("update".equals(action)) {
                int idTarget = Integer.parseInt(req.getParameter("idTarget"));
                double nilaiSaatIni = Double.parseDouble(req.getParameter("nilaiSaatIni"));

                dao.updateNilaiSaatIni(m.getId(), idTarget, nilaiSaatIni);

                resp.sendRedirect(req.getContextPath() + "/target");
                return;
            }

            resp.sendRedirect(req.getContextPath() + "/target");

        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Operasi gagal (SQL): " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/targetNilai.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Operasi gagal: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/targetNilai.jsp").forward(req, resp);
        }
    }
}
