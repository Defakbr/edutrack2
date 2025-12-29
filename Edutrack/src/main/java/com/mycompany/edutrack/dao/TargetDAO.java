package com.mycompany.edutrack.dao;

import com.mycompany.edutrack.config.DB;
import com.mycompany.edutrack.model.Target;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TargetDAO {

    public List<Target> getByMahasiswa(int mahasiswaId) throws SQLException {
        List<Target> list = new ArrayList<>();
        String sql = "SELECT id_target, mata_kuliah, nilai_target, nilai_sementara " +
                     "FROM target WHERE mahasiswa_id=? ORDER BY mata_kuliah";

        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, mahasiswaId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Target t = new Target();
                    t.setIdTarget(rs.getInt("id_target"));
                    t.setMataKuliah(rs.getString("mata_kuliah"));
                    t.setNilaiTarget(rs.getDouble("nilai_target"));

                    // mapping dari kolom nilai_sementara -> nilaiSaatIni
                    t.setNilaiSaatIni(rs.getDouble("nilai_sementara"));
                    list.add(t);
                }
            }
        }
        return list;
    }

    public void insert(int mahasiswaId, String mataKuliah, double nilaiTarget) throws SQLException {
        String sql = "INSERT INTO target(mahasiswa_id, mata_kuliah, nilai_target, nilai_sementara) VALUES(?,?,?,0)";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, mahasiswaId);
            ps.setString(2, mataKuliah);
            ps.setDouble(3, nilaiTarget);
            ps.executeUpdate();
        }
    }

    // sebelumnya: updateNilaiSementara
    public void updateNilaiSaatIni(int mahasiswaId, int idTarget, double nilaiSaatIni) throws SQLException {
        String sql = "UPDATE target SET nilai_sementara=? WHERE id_target=? AND mahasiswa_id=?";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setDouble(1, nilaiSaatIni);
            ps.setInt(2, idTarget);
            ps.setInt(3, mahasiswaId);
            ps.executeUpdate();
        }
    }
}
