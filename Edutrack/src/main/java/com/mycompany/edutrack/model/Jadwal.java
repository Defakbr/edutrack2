package com.mycompany.edutrack.model;

public class Jadwal {

    private int idJadwal;
    private String mataKuliah;
    private String hari;
    private String waktu;       // contoh: "09:00-11:00"
    private double durasiJam;   // contoh: 2.0
    private boolean selesai;

    public int getIdJadwal() {
        return idJadwal;
    }

    public void setIdJadwal(int idJadwal) {
        this.idJadwal = idJadwal;
    }

    public String getMataKuliah() {
        return mataKuliah;
    }

    public void setMataKuliah(String mataKuliah) {
        this.mataKuliah = mataKuliah;
    }

    public String getHari() {
        return hari;
    }

    public void setHari(String hari) {
        this.hari = hari;
    }

    public String getWaktu() {
        return waktu;
    }

    public void setWaktu(String waktu) {
        this.waktu = waktu;
    }

    public double getDurasiJam() {
        return durasiJam;
    }

    public void setDurasiJam(double durasiJam) {
        this.durasiJam = durasiJam;
    }

    public boolean isSelesai() {
        return selesai;
    }

    public void setSelesai(boolean selesai) {
        this.selesai = selesai;
    }

    // UML
    public void tandaiSelesai() {
        this.selesai = true;
    }

    @Override
    public String toString() {
        return "Jadwal{" +
                "idJadwal=" + idJadwal +
                ", mataKuliah='" + mataKuliah + '\'' +
                ", hari='" + hari + '\'' +
                ", waktu='" + waktu + '\'' +
                ", durasiJam=" + durasiJam +
                ", selesai=" + selesai +
                '}';
    }
}
