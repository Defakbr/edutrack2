package com.mycompany.edutrack.dao;

import com.mycompany.edutrack.config.DB;
import com.mycompany.edutrack.model.Mahasiswa;

import java.sql.*;

public class MahasiswaDAO {

    public boolean nimExists(String nim) throws SQLException {
        String sql = "SELECT 1 FROM mahasiswa WHERE nim=? LIMIT 1";
        try (Connection c = DB.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, nim);
            try (ResultSet rs = ps.executeQuery()) { return rs.next(); }
        }
    }

    public void register(String nim, String jurusan, String password) throws SQLException {
        String sql = "INSERT INTO mahasiswa(nim, jurusan, password) VALUES(?,?,?)";
        try (Connection c = DB.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, nim);
            ps.setString(2, jurusan);
            ps.setString(3, password);
            ps.executeUpdate();
        }
    }

    public Mahasiswa login(String nim, String password) throws SQLException {
        String sql = "SELECT id, nim, jurusan FROM mahasiswa WHERE nim=? AND password=?";
        try (Connection c = DB.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, nim);
            ps.setString(2, password);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                Mahasiswa m = new Mahasiswa();
                m.setId(rs.getInt("id"));
                m.setNim(rs.getString("nim"));
                m.setJurusan(rs.getString("jurusan"));
                return m;
            }
        }
    }
}
