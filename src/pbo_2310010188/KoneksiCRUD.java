package pbo_2310010188;

import java.sql.*;
import javax.swing.JOptionPane;
import javax.swing.JTable;
import javax.swing.table.DefaultTableModel;

/**
 *
 * @author Zerlcat (Diadaptasi oleh AI)
 */
public class KoneksiCRUD {
    private String database = "pbo_2310010188"; // Pastikan nama database ini sesuai
    private String username = "root";
    private String password = "";
    private String url = "jdbc:mysql://localhost/" + database;
    public Connection koneksiDB;

    public KoneksiCRUD() {
        try {
            Driver driverKoneksi = new com.mysql.jdbc.Driver(); // Driver lama
            DriverManager.registerDriver(driverKoneksi);
            koneksiDB = DriverManager.getConnection(url, username, password);
            System.out.println("Berhasil koneksi ke Database " + database);
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Koneksi: " + e.getMessage());
            System.exit(0); // Keluar jika koneksi gagal
        }
    }

    // Metode generik untuk load data (dipakai oleh Kategori, Program, Jenis)
    public void loadData(JTable tabel, DefaultTableModel model, String sql) {
        model.getDataVector().removeAllElements();
        model.fireTableDataChanged();
        
        try {
            Statement perintah = koneksiDB.createStatement();
            ResultSet rs = perintah.executeQuery(sql);
            ResultSetMetaData data = rs.getMetaData();
            int kolom = data.getColumnCount();

            while (rs.next()) {
                Object[] baris = new Object[kolom];
                for (int i = 0; i < kolom; i++) {
                    baris[i] = rs.getObject(i + 1);
                }
                model.addRow(baris);
            }
            tabel.setModel(model);
            rs.close();
            perintah.close();
        } catch (Exception e) {
            JOptionPane.showMessageDialog(null, "Error load data: " + e.getMessage());
        }
    }

    // --- METODE UNTUK FRAME USER ---
    
    public void simpanUser(String id, String nama, String user, String pass, String level) {
        try {
            String sql = "INSERT INTO user (id_user, nama_user, username, password, level) VALUE (?, ?, ?, MD5(?), ?)";
            PreparedStatement perintah = koneksiDB.prepareStatement(sql);
            perintah.setString(1, id);
            perintah.setString(2, nama);
            perintah.setString(3, user);
            perintah.setString(4, pass); // Password di-hash dengan MD5 di database
            perintah.setString(5, level);
            perintah.executeUpdate();
            JOptionPane.showMessageDialog(null, "User Berhasil Disimpan!");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Simpan User: " + e.getMessage());
        }
    }

    public void ubahUser(String id, String nama, String user, String pass, String level) {
        try {
            // SQL untuk update data, termasuk password baru (di-hash)
            String sql = "UPDATE user SET nama_user=?, username=?, password=MD5(?), level=? WHERE id_user=?";
            PreparedStatement perintah = koneksiDB.prepareStatement(sql);
            perintah.setString(1, nama);
            perintah.setString(2, user);
            perintah.setString(3, pass);
            perintah.setString(4, level);
            perintah.setString(5, id);
            perintah.executeUpdate();
            JOptionPane.showMessageDialog(null, "User Berhasil Diubah!");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Ubah User: " + e.getMessage());
        }
    }

    public void hapusUser(String id) {
        try {
            String sql = "DELETE FROM user WHERE id_user=?";
            PreparedStatement perintah = koneksiDB.prepareStatement(sql);
            perintah.setString(1, id);
            perintah.executeUpdate();
            JOptionPane.showMessageDialog(null, "User Berhasil Dihapus!");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Hapus User: " + e.getMessage());
        }
    }

    // --- METODE UNTUK FRAME RENCANA PEMBANGUNAN ---
    
    public void simpanRencanaPembangunan(String id, String nama, String lokasi, double anggaran) {
        try {
            String sql = "INSERT INTO rencana_pembangunan (id_rencana, nama_rencana, lokasi, anggaran) VALUE (?, ?, ?, ?)";
            PreparedStatement perintah = koneksiDB.prepareStatement(sql);
            perintah.setString(1, id);
            perintah.setString(2, nama);
            perintah.setString(3, lokasi);
            perintah.setDouble(4, anggaran);
            perintah.executeUpdate();
            JOptionPane.showMessageDialog(null, "Rencana Pembangunan Berhasil Disimpan!");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Simpan Rencana: " + e.getMessage());
        }
    }
    
    public void ubahRencanaPembangunan(String id, String nama, String lokasi, double anggaran) {
        try {
            String sql = "UPDATE rencana_pembangunan SET nama_rencana=?, lokasi=?, anggaran=? WHERE id_rencana=?";
            PreparedStatement perintah = koneksiDB.prepareStatement(sql);
            perintah.setString(1, nama);
            perintah.setString(2, lokasi);
            perintah.setDouble(3, anggaran);
            perintah.setString(4, id);
            perintah.executeUpdate();
            JOptionPane.showMessageDialog(null, "Rencana Pembangunan Berhasil Diubah!");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Ubah Rencana: " + e.getMessage());
        }
    }

    public void hapusRencanaPembangunan(String id) {
        try {
            String sql = "DELETE FROM rencana_pembangunan WHERE id_rencana=?";
            PreparedStatement perintah = koneksiDB.prepareStatement(sql);
            perintah.setString(1, id);
            perintah.executeUpdate();
            JOptionPane.showMessageDialog(null, "Rencana Pembangunan Berhasil Dihapus!");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Hapus Rencana: " + e.getMessage());
        }
    }

    // --- METODE UNTUK FRAME KATEGORI ---
    // Asumsi tabel: kategori (id_kategori, nama_kategori)
    
    public void simpanKategori(String id, String nama) {
        try {
            String sql = "INSERT INTO kategori (id_kategori, nama_kategori) VALUE (?, ?)";
            PreparedStatement perintah = koneksiDB.prepareStatement(sql);
            perintah.setString(1, id);
            perintah.setString(2, nama);
            perintah.executeUpdate();
            JOptionPane.showMessageDialog(null, "Kategori Berhasil Disimpan!");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Simpan Kategori: " + e.getMessage());
        }
    }

    public void ubahKategori(String id, String nama) {
        try {
            String sql = "UPDATE kategori SET nama_kategori=? WHERE id_kategori=?";
            PreparedStatement perintah = koneksiDB.prepareStatement(sql);
            perintah.setString(1, nama);
            perintah.setString(2, id);
            perintah.executeUpdate();
            JOptionPane.showMessageDialog(null, "Kategori Berhasil Diubah!");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Ubah Kategori: " + e.getMessage());
        }
    }

    public void hapusKategori(String id) {
        try {
            String sql = "DELETE FROM kategori WHERE id_kategori=?";
            PreparedStatement perintah = koneksiDB.prepareStatement(sql);
            perintah.setString(1, id);
            perintah.executeUpdate();
            JOptionPane.showMessageDialog(null, "Kategori Berhasil Dihapus!");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Hapus Kategori: " + e.getMessage());
        }
    }

    // --- METODE UNTUK FRAME PROGRAM ---
    // Asumsi tabel: program (id_program, nama_program)
    
    public void simpanProgram(String id, String nama) {
        try {
            String sql = "INSERT INTO program (id_program, nama_program) VALUE (?, ?)";
            PreparedStatement perintah = koneksiDB.prepareStatement(sql);
            perintah.setString(1, id);
            perintah.setString(2, nama);
            perintah.executeUpdate();
            JOptionPane.showMessageDialog(null, "Program Berhasil Disimpan!");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Simpan Program: " + e.getMessage());
        }
    }

    public void ubahProgram(String id, String nama) {
        try {
            String sql = "UPDATE program SET nama_program=? WHERE id_program=?";
            PreparedStatement perintah = koneksiDB.prepareStatement(sql);
            perintah.setString(1, nama);
            perintah.setString(2, id);
            perintah.executeUpdate();
            JOptionPane.showMessageDialog(null, "Program Berhasil Diubah!");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Ubah Program: " + e.getMessage());
        }
    }

    public void hapusProgram(String id) {
        try {
            String sql = "DELETE FROM program WHERE id_program=?";
            PreparedStatement perintah = koneksiDB.prepareStatement(sql);
            perintah.setString(1, id);
            perintah.executeUpdate();
            JOptionPane.showMessageDialog(null, "Program Berhasil Dihapus!");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Hapus Program: " + e.getMessage());
        }
    }

    // --- METODE UNTUK FRAME JENIS PEMBANGUNAN ---
    // Asumsi tabel: jenis_pembangunan (id_jenis, nama_jenis)
    
    public void simpanJenisPembangunan(String id, String nama) {
        try {
            String sql = "INSERT INTO jenis_pembangunan (id_jenis, nama_jenis) VALUE (?, ?)";
            PreparedStatement perintah = koneksiDB.prepareStatement(sql);
            perintah.setString(1, id);
            perintah.setString(2, nama);
            perintah.executeUpdate();
            JOptionPane.showMessageDialog(null, "Jenis Pembangunan Berhasil Disimpan!");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Simpan Jenis: " + e.getMessage());
        }
    }

    public void ubahJenisPembangunan(String id, String nama) {
        try {
            String sql = "UPDATE jenis_pembangunan SET nama_jenis=? WHERE id_jenis=?";
            PreparedStatement perintah = koneksiDB.prepareStatement(sql);
            perintah.setString(1, nama);
            perintah.setString(2, id);
            perintah.executeUpdate();
            JOptionPane.showMessageDialog(null, "Jenis Pembangunan Berhasil Diubah!");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Ubah Jenis: " + e.getMessage());
        }
    }

    public void hapusJenisPembangunan(String id) {
        try {
            String sql = "DELETE FROM jenis_pembangunan WHERE id_jenis=?";
            PreparedStatement perintah = koneksiDB.prepareStatement(sql);
            perintah.setString(1, id);
            perintah.executeUpdate();
            JOptionPane.showMessageDialog(null, "Jenis Pembangunan Berhasil Dihapus!");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Hapus Jenis: " + e.getMessage());
        }
    }

    public void simpanUser(String id, String user, String pass, String level) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    public void ubahUser(String id, String user, String pass, String level) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
}