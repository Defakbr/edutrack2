package com.mycompany.edutrack.model;

public class Mahasiswa {
    private int id;            // untuk DB
    private String nim;
    private String jurusan;
    private Planner planner = new Planner();

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNim() { return nim; }
    public void setNim(String nim) { this.nim = nim; }

    public String getJurusan() { return jurusan; }
    public void setJurusan(String jurusan) { this.jurusan = jurusan; }

    public Planner getPlanner() { return planner; }
    public void setPlanner(Planner planner) { this.planner = planner; }

    public void tambahJadwal(Jadwal j) { planner.tambahJadwal(j); }
    public void tambahTarget(Target t) { planner.tambahTarget(t); }

    public String lihatLaporan() { return planner.generateReport(); }

    public void login() {}
    public void logout() {}
}
