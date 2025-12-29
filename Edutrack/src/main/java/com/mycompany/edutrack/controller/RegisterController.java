package com.mycompany.edutrack.controller;

import com.mycompany.edutrack.dao.MahasiswaDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/register")
public class RegisterController extends HttpServlet {
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
    }

    @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String nim = req.getParameter("nim");
        String jurusan = req.getParameter("jurusan");
        String pass = req.getParameter("password");

        MahasiswaDAO dao = new MahasiswaDAO();

        try {
            if (dao.nimExists(nim)) {
                req.setAttribute("error", "NIM sudah terdaftar. Silakan login.");
                req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
                return;
            }
            dao.register(nim, jurusan, pass);
            resp.sendRedirect(req.getContextPath() + "/login");
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Register gagal: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
        }
    }
}
