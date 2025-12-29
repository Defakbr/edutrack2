package com.mycompany.edutrack.model;

import java.util.ArrayList;
import java.util.List;

public class Planner {

    // sesuai UML
    private final List<Jadwal> daftarJadwal = new ArrayList<>();
    private final List<Target> daftarTarget = new ArrayList<>();

    public List<Jadwal> getDaftarJadwal() {
        return daftarJadwal;
    }

    public List<Target> getDaftarTarget() {
        return daftarTarget;
    }

    public void tambahJadwal(Jadwal jadwal) {
        if (jadwal != null) daftarJadwal.add(jadwal);
    }

    public void tambahTarget(Target target) {
        if (target != null) daftarTarget.add(target);
    }

    // UML
    public boolean tandaiSelesai(int id) {
        for (Jadwal j : daftarJadwal) {
            if (j.getIdJadwal() == id) {
                j.tandaiSelesai();
                return true;
            }
        }
        return false;
    }

    // UML
    public boolean updateNilaiTarget(int idTarget, double nilaiSaatIni) {
        for (Target t : daftarTarget) {
            if (t.getIdTarget() == idTarget) {
                t.updateNilai(nilaiSaatIni);
                return true;
            }
        }
        return false;
    }

    // UML
    public double hitungTotalJam() {
        double total = 0.0;
        for (Jadwal j : daftarJadwal) {
            total += j.getDurasiJam();
        }
        return total;
    }

    // REPORT: tambah KKM + motivasi
    public String generateReport() {
        StringBuilder sb = new StringBuilder();
        final double KKM = 75.0; // ubah kalau kampus kamu beda

        sb.append("=== REPORT EDUTRACK ===\n");
        sb.append("Total Jam Belajar: ")
          .append(String.format("%.1f", hitungTotalJam()))
          .append("\n\n");

        sb.append("Jadwal:\n");
        if (daftarJadwal.isEmpty()) {
            sb.append("- Belum ada jadwal\n");
        } else {
            for (Jadwal j : daftarJadwal) {
                sb.append("- ")
                  .append(j.getMataKuliah())
                  .append(" | ")
                  .append(capitalize(j.getHari()))
                  .append(" | ")
                  .append(j.getWaktu())
                  .append(" | ")
                  .append(String.format("%.1f", j.getDurasiJam()))
                  .append(" jam")
                  .append(j.isSelesai() ? " (Selesai)" : " (Belum)")
                  .append("\n");
            }
        }

        sb.append("\nTarget Nilai:\n");
        if (daftarTarget.isEmpty()) {
            sb.append("- Belum ada target\n");
        } else {
            for (Target t : daftarTarget) {
                double sekarang = t.getNilaiSaatIni();
                double target = t.getNilaiTarget();
                double progress = t.hitungProgress();

                String motivasi;
                if (target > 0 && sekarang >= target) {
                    motivasi = "🔥 Target tercapai! Mantap, pertahankan.";
                } else if (sekarang >= KKM) {
                    double sisa = (target > 0) ? (target - sekarang) : 0;
                    motivasi = (target > 0)
                            ? "✅ Sudah lulus KKM! Tinggal " + formatNilai(sisa) + " poin lagi ke target."
                            : "✅ Sudah lulus KKM! Pertahankan konsistensi.";
                } else {
                    double kurang = KKM - sekarang;
                    motivasi = "💪 Ayo kejar KKM! Kurang " + formatNilai(kurang) + " poin lagi. Kamu bisa!";
                }

                sb.append("- ")
                  .append(t.getMataKuliah())
                  .append(" | Target ")
                  .append(formatNilai(target))
                  .append(" | KKM ")
                  .append(formatNilai(KKM))
                  .append(" | Nilai Saat Ini ")
                  .append(formatNilai(sekarang))
                  .append(" | Progress ")
                  .append(String.format("%.2f", progress))
                  .append("%\n")
                  .append("  ")
                  .append(motivasi)
                  .append("\n");
            }
        }

        return sb.toString();
    }

    private String capitalize(String s) {
        if (s == null || s.trim().isEmpty()) return "-";
        s = s.trim();
        return s.substring(0, 1).toUpperCase() + s.substring(1);
    }

    private String formatNilai(double n) {
        if (n == (long) n) return String.valueOf((long) n);
        return String.format("%.2f", n);
    }
}
