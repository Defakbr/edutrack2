package com.mycompany.edutrack.dao;

import com.mycompany.edutrack.config.DB;
import com.mycompany.edutrack.model.Jadwal;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class JadwalDAO {

    public List<Jadwal> getByMahasiswa(int mahasiswaId) throws SQLException {
        List<Jadwal> list = new ArrayList<>();
        String sql = "SELECT id_jadwal, mata_kuliah, hari, waktu, durasi_jam, selesai " +
                     "FROM jadwal WHERE mahasiswa_id=? ORDER BY id_jadwal DESC";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, mahasiswaId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Jadwal j = new Jadwal();
                    j.setIdJadwal(rs.getInt("id_jadwal"));
                    j.setMataKuliah(rs.getString("mata_kuliah"));
                    j.setHari(rs.getString("hari"));
                    j.setWaktu(rs.getString("waktu"));
                    j.setDurasiJam(rs.getDouble("durasi_jam"));
                    j.setSelesai(rs.getBoolean("selesai"));
                    list.add(j);
                }
            }
        }
        return list;
    }

    public Jadwal getById(int mahasiswaId, int idJadwal) throws SQLException {
        String sql = "SELECT id_jadwal, mata_kuliah, hari, waktu, durasi_jam, selesai " +
                     "FROM jadwal WHERE mahasiswa_id=? AND id_jadwal=?";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, mahasiswaId);
            ps.setInt(2, idJadwal);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Jadwal j = new Jadwal();
                    j.setIdJadwal(rs.getInt("id_jadwal"));
                    j.setMataKuliah(rs.getString("mata_kuliah"));
                    j.setHari(rs.getString("hari"));
                    j.setWaktu(rs.getString("waktu"));
                    j.setDurasiJam(rs.getDouble("durasi_jam"));
                    j.setSelesai(rs.getBoolean("selesai"));
                    return j;
                }
            }
        }
        return null;
    }

    public void insert(int mahasiswaId, Jadwal j) throws SQLException {
        String sql = "INSERT INTO jadwal(mahasiswa_id, mata_kuliah, hari, waktu, durasi_jam, selesai) " +
                     "VALUES(?,?,?,?,?,false)";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, mahasiswaId);
            ps.setString(2, j.getMataKuliah());
            ps.setString(3, j.getHari());
            ps.setString(4, j.getWaktu());
            ps.setDouble(5, j.getDurasiJam());
            ps.executeUpdate();
        }
    }

    public void update(int mahasiswaId, Jadwal j) throws SQLException {
        String sql = "UPDATE jadwal SET mata_kuliah=?, hari=?, waktu=?, durasi_jam=? " +
                     "WHERE mahasiswa_id=? AND id_jadwal=?";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(1, j.getMataKuliah());
            ps.setString(2, j.getHari());
            ps.setString(3, j.getWaktu());
            ps.setDouble(4, j.getDurasiJam());
            ps.setInt(5, mahasiswaId);
            ps.setInt(6, j.getIdJadwal());
            ps.executeUpdate();
        }
    }

    public void delete(int mahasiswaId, int idJadwal) throws SQLException {
        String sql = "DELETE FROM jadwal WHERE mahasiswa_id=? AND id_jadwal=?";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, mahasiswaId);
            ps.setInt(2, idJadwal);
            ps.executeUpdate();
        }
    }

    public void tandaiSelesai(int mahasiswaId, int idJadwal) throws SQLException {
        String sql = "UPDATE jadwal SET selesai=true WHERE mahasiswa_id=? AND id_jadwal=?";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, mahasiswaId);
            ps.setInt(2, idJadwal);
            ps.executeUpdate();
        }
    }
}
