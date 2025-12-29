package com.mycompany.edutrack.dao;

import com.mycompany.edutrack.config.DB;
import com.mycompany.edutrack.model.User;

import java.sql.*;

public class UserDAO {

    public User login(String email, String password) throws SQLException {
        String sql = "SELECT id, nama, email FROM users WHERE email=? AND password=?";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User u = new User();
                    u.setId(rs.getInt("id"));
                    u.setNama(rs.getString("nama"));
                    u.setEmail(rs.getString("email"));
                    return u;
                }
            }
        }
        return null;
    }

    public boolean emailExists(String email) throws SQLException {
        String sql = "SELECT 1 FROM users WHERE email=? LIMIT 1";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    public void register(String nama, String email, String password) throws SQLException {
        String sql = "INSERT INTO users(nama, email, password) VALUES(?,?,?)";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(1, nama);
            ps.setString(2, email);
            ps.setString(3, password);

            ps.executeUpdate(); // kalau gagal, akan throw SQLException
        }
    }
}
