/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.edutrack.controller;

import com.mycompany.edutrack.dao.NilaiDAO;
import com.mycompany.edutrack.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/nilai")
public class NilaiController extends HttpServlet {

    private final NilaiDAO dao = new NilaiDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User u = (User) req.getSession().getAttribute("user");
        req.setAttribute("nilai", dao.getByUser(u.getId()));

        // /nilai?edit=1 -> form update nilai
        if ("1".equals(req.getParameter("edit"))) {
            req.getRequestDispatcher("/WEB-INF/views/updateNilai.jsp").forward(req, resp);
            return;
        }

        req.getRequestDispatcher("/WEB-INF/views/targetNilai.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        User u = (User) req.getSession().getAttribute("user");

        double target = Double.parseDouble(req.getParameter("targetIpk"));
        String catatan = req.getParameter("catatan");

        dao.upsert(u.getId(), target, catatan);
        resp.sendRedirect(req.getContextPath() + "/nilai");
    }
}
