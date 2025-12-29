package com.mycompany.edutrack.model;

public class Target {

    private int idTarget;
    private String mataKuliah;
    private double nilaiTarget;
    private double nilaiSaatIni; // sebelumnya nilaiSementara

    public int getIdTarget() {
        return idTarget;
    }

    public void setIdTarget(int idTarget) {
        this.idTarget = idTarget;
    }

    public String getMataKuliah() {
        return mataKuliah;
    }

    public void setMataKuliah(String mataKuliah) {
        this.mataKuliah = mataKuliah;
    }

    public double getNilaiTarget() {
        return nilaiTarget;
    }

    public void setNilaiTarget(double nilaiTarget) {
        this.nilaiTarget = nilaiTarget;
    }

    public double getNilaiSaatIni() {
        return nilaiSaatIni;
    }

    public void setNilaiSaatIni(double nilaiSaatIni) {
        this.nilaiSaatIni = nilaiSaatIni;
    }

    // UML: updateNilai(nilai)
    public void updateNilai(double nilai) {
        this.nilaiSaatIni = nilai;
    }

    // UML: hitungProgress()
    public double hitungProgress() {
        if (nilaiTarget <= 0) return 0.0;
        double p = (nilaiSaatIni / nilaiTarget) * 100.0;
        if (p < 0) p = 0;
        if (p > 100) p = 100;
        return p;
    }
}
