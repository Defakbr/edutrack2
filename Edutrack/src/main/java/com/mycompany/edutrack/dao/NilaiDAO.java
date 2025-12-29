/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.edutrack.dao;

import com.mycompany.edutrack.config.DB;
import com.mycompany.edutrack.model.Nilai;

import java.sql.*;

public class NilaiDAO {

    public Nilai getByUser(int userId) {
        String sql = "SELECT user_id, target_ipk, catatan FROM nilai WHERE user_id=?";

        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Nilai n = new Nilai();
                    n.setUserId(rs.getInt("user_id"));
                    n.setTargetIpk(rs.getDouble("target_ipk"));
                    n.setCatatan(rs.getString("catatan"));
                    return n;
                }
            }
        } catch (Exception e) { e.printStackTrace(); }

        return null;
    }

    public boolean upsert(int userId, double targetIpk, String catatan) {
        String sql =
            "INSERT INTO nilai(user_id, target_ipk, catatan) VALUES(?,?,?) " +
            "ON DUPLICATE KEY UPDATE target_ipk=VALUES(target_ipk), catatan=VALUES(catatan)";

        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setDouble(2, targetIpk);
            ps.setString(3, catatan);
            return ps.executeUpdate() > 0;

        } catch (Exception e) { e.printStackTrace(); }

        return false;
    }
}
