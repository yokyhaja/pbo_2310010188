package form;

import java.sql.*;
import javax.swing.table.*;
import javax.swing.*;
import java.util.logging.Level;
import java.util.logging.Logger;
// Ganti ini dengan kelas koneksi Anda yang sebenarnya
import pbo_2310010188.KoneksiCRUD; 

/**
 *
 * @author ACER (Versi perbaikan oleh Gemini)
 */
public class FrameRencanaPembangunan extends javax.swing.JFrame {

    private KoneksiCRUD crudObj;
    private DefaultTableModel modelTabel;
    
    /**
     * Creates new form FrameRencanaPembangunan
     */
    public FrameRencanaPembangunan() {
        // 1. Inisialisasi komponen (dibuat oleh NetBeans)
        initComponents(); 
        
        this.setLocationRelativeTo(null);
        
        // 2. Inisialisasi Objek CRUD
        crudObj = new KoneksiCRUD(); 
        
        // 3. Setup Tabel (sekarang aman karena jTable1 sudah dibuat oleh initComponents())
        setupTabel();
        
        // 4. Load data awal
        loadDataRencana("");
    }
    
    // --- METODE SETUP TABEL ---
    private void setupTabel() {
        modelTabel = new DefaultTableModel();
        jTable1.setModel(modelTabel);
            
        // Kolom Tabel (Sesuai skema 'rencana_pembangunan' di database)
        //
        modelTabel.addColumn("ID"); 
        modelTabel.addColumn("Program ID");
        modelTabel.addColumn("Jenis ID");
        modelTabel.addColumn("Kategori ID");
        modelTabel.addColumn("Lokasi");
        modelTabel.addColumn("Alamat"); // <-- Diperbaiki dari 'Anggaran' menjadi 'Alamat'
    }
    
    // --- METODE UTILITY & CRUD ---

    private void clearFields() {
        jTextField1.setText(""); // ID
        jTextField2.setText(""); // Program ID
        jTextField3.setText(""); // Jenis ID
        jTextField4.setText(""); // Kategori ID
        jTextField5.setText(""); // Lokasi
        jTextField6.setText(""); // Alamat
        jTextField1.setEnabled(true); // Aktifkan kembali field ID
    }
    
    private void loadDataRencana(String keyword) {
        String sql;
        String table = "rencana_pembangunan";
        
        // Query disesuaikan dengan skema SQL
        if (keyword.isEmpty()) { 
            sql = "SELECT id, program_id, jenis_id, kategori_id, lokasi, alamat FROM " + table;
        } else {
            sql = "SELECT id, program_id, jenis_id, kategori_id, lokasi, alamat FROM " + table + " WHERE "
                + "lokasi LIKE '%" + keyword + "%' OR "
                + "alamat LIKE '%" + keyword + "%'"; // <-- Pencarian berdasarkan alamat
        }

        if (modelTabel == null) return;
        
        modelTabel.getDataVector().removeAllElements();
        modelTabel.fireTableDataChanged();
        
        try (Statement perintah = crudObj.koneksiDB.createStatement();
             ResultSet rs = perintah.executeQuery(sql)) {
            
            while(rs.next()) {
                Object[] baris = {
                    rs.getString("id"),
                    rs.getString("program_id"),
                    rs.getString("jenis_id"),
                    rs.getString("kategori_id"),
                    rs.getString("lokasi"),
                    rs.getString("alamat") // <-- Mengambil data 'alamat'
                };
                modelTabel.addRow(baris);
            }
        } catch (Exception e) {
            JOptionPane.showMessageDialog(null, "Error load data rencana: " + e.getMessage(), "Error Database", JOptionPane.ERROR_MESSAGE);
        }
    }

    private void simpanRencana() {
        String id = jTextField1.getText();
        String program = jTextField2.getText();
        String jenis = jTextField3.getText();
        String kategori = jTextField4.getText();
        String lokasi = jTextField5.getText();
        String alamat = jTextField6.getText(); // <-- Menggunakan alamat

        if (id.isEmpty() || lokasi.isEmpty()) { // Pengecekan disederhanakan
            JOptionPane.showMessageDialog(null, "ID dan Lokasi harus diisi!", "Peringatan", JOptionPane.WARNING_MESSAGE);
            return;
        }

        try {
            // SQL disesuaikan dengan skema
            String sql = "INSERT INTO rencana_pembangunan (id, program_id, jenis_id, kategori_id, lokasi, alamat) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = crudObj.koneksiDB.prepareStatement(sql);
            
            ps.setString(1, id);
            ps.setString(2, program);
            ps.setString(3, jenis);
            ps.setString(4, kategori);
            ps.setString(5, lokasi);
            ps.setString(6, alamat); // <-- Menyimpan alamat

            ps.executeUpdate();
            JOptionPane.showMessageDialog(null, "Data Rencana Pembangunan berhasil disimpan.", "Informasi", JOptionPane.INFORMATION_MESSAGE);
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Simpan Data: " + e.getMessage(), "Error", JOptionPane.ERROR_MESSAGE);
        }
    }

    private void ubahRencana() {
        String id = jTextField1.getText();
        String program = jTextField2.getText();
        String jenis = jTextField3.getText();
        String kategori = jTextField4.getText();
        String lokasi = jTextField5.getText();
        String alamat = jTextField6.getText(); // <-- Menggunakan alamat

        if (id.isEmpty()) {
            JOptionPane.showMessageDialog(null, "Pilih data yang akan diubah dari tabel!", "Peringatan", JOptionPane.WARNING_MESSAGE);
            return;
        }

        try {
            // SQL disesuaikan dengan skema
            String sql = "UPDATE rencana_pembangunan SET program_id=?, jenis_id=?, kategori_id=?, lokasi=?, alamat=? WHERE id=?";
            PreparedStatement ps = crudObj.koneksiDB.prepareStatement(sql);
            
            ps.setString(1, program);
            ps.setString(2, jenis);
            ps.setString(3, kategori);
            ps.setString(4, lokasi);
            ps.setString(5, alamat); // <-- Mengubah alamat
            ps.setString(6, id); 

            ps.executeUpdate();
            JOptionPane.showMessageDialog(null, "Data Rencana Pembangunan berhasil diubah.", "Informasi", JOptionPane.INFORMATION_MESSAGE);
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error Ubah Data: " + e.getMessage(), "Error", JOptionPane.ERROR_MESSAGE);
        }
    }

    private void hapusRencana() {
        String id = jTextField1.getText();

        if (id.isEmpty()) {
            JOptionPane.showMessageDialog(null, "Pilih data yang akan dihapus dari tabel!", "Peringatan", JOptionPane.WARNING_MESSAGE);
            return;
        }

        int konfirmasi = JOptionPane.showConfirmDialog(null, "Yakin ingin menghapus data rencana " + id + "?", "Konfirmasi Hapus", JOptionPane.YES_NO_OPTION);
        if (konfirmasi == JOptionPane.YES_OPTION) {
            try {
                String sql = "DELETE FROM rencana_pembangunan WHERE id=?";
                PreparedStatement ps = crudObj.koneksiDB.prepareStatement(sql);
                
                ps.setString(1, id);
                
                ps.executeUpdate();
                JOptionPane.showMessageDialog(null, "Data Rencana Pembangunan berhasil dihapus.", "Informasi", JOptionPane.INFORMATION_MESSAGE);
            } catch (SQLException e) {
                JOptionPane.showMessageDialog(null, "Error Hapus Data: " + e.getMessage(), "Error", JOptionPane.ERROR_MESSAGE);
            }
        }
    }

    /**
     * This method is called from within the constructor to initialize the form.
     * WARNING: Do NOT modify this code. The content of this method is always
     * regenerated by the Form Editor.
     */
    @SuppressWarnings("unchecked")
    // <editor-fold defaultstate="collapsed" desc="Generated Code">//GEN-BEGIN:initComponents
    private void initComponents() {

        jLabel1 = new javax.swing.JLabel();
        jLabel2 = new javax.swing.JLabel();
        jLabel3 = new javax.swing.JLabel();
        jLabel4 = new javax.swing.JLabel();
        jLabel5 = new javax.swing.JLabel();
        jLabel6 = new javax.swing.JLabel();
        jLabel7 = new javax.swing.JLabel();
        jTextField1 = new javax.swing.JTextField();
        jTextField2 = new javax.swing.JTextField();
        jTextField3 = new javax.swing.JTextField();
        jTextField4 = new javax.swing.JTextField();
        jTextField5 = new javax.swing.JTextField();
        jTextField6 = new javax.swing.JTextField();
        jButton1 = new javax.swing.JButton();
        jButton2 = new javax.swing.JButton();
        jButton3 = new javax.swing.JButton();
        jTextField7 = new javax.swing.JTextField();
        jScrollPane1 = new javax.swing.JScrollPane();
        jTable1 = new javax.swing.JTable();

        setDefaultCloseOperation(javax.swing.WindowConstants.DISPOSE_ON_CLOSE);
        setTitle("Form Rencana Pembangunan");

        jLabel1.setText("ID Rencana");

        jLabel2.setText("Program ID");

        jLabel3.setText("Jenis ID");

        jLabel4.setText("Kategori ID");

        jLabel5.setText("Lokasi");

        jLabel6.setText("Alamat");

        jLabel7.setText("Cari Data");

        jButton1.setText("Simpan");
        jButton1.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                jButton1ActionPerformed(evt);
            }
        });

        jButton2.setText("Ubah");
        jButton2.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                jButton2ActionPerformed(evt);
            }
        });

        jButton3.setText("Hapus");
        jButton3.addActionListener(new java.awt.event.ActionListener() {
            public void actionPerformed(java.awt.event.ActionEvent evt) {
                jButton3ActionPerformed(evt);
            }
        });

        jTextField7.addKeyListener(new java.awt.event.KeyAdapter() {
            public void keyReleased(java.awt.event.KeyEvent evt) {
                jTextField7KeyReleased(evt);
            }
        });

        jTable1.setModel(new javax.swing.table.DefaultTableModel(
            new Object [][] {

            },
            new String [] {

            }
        ));
        jTable1.addMouseListener(new java.awt.event.MouseAdapter() {
            public void mouseClicked(java.awt.event.MouseEvent evt) {
                jTable1MouseClicked(evt);
            }
        });
        jScrollPane1.setViewportView(jTable1);

        javax.swing.GroupLayout layout = new javax.swing.GroupLayout(getContentPane());
        getContentPane().setLayout(layout);
        layout.setHorizontalGroup(
            layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
            .addGroup(layout.createSequentialGroup()
                .addGap(18, 18, 18)
                .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING, false)
                    .addComponent(jScrollPane1, javax.swing.GroupLayout.PREFERRED_SIZE, 0, Short.MAX_VALUE)
                    .addGroup(layout.createSequentialGroup()
                        .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
                            .addComponent(jLabel1)
                            .addComponent(jLabel2)
                            .addComponent(jLabel3)
                            .addComponent(jLabel4)
                            .addComponent(jLabel5)
                            .addComponent(jLabel6))
                        .addGap(24, 24, 24)
                        .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING, false)
                            .addComponent(jTextField1)
                            .addComponent(jTextField2)
                            .addComponent(jTextField3)
                            .addComponent(jTextField4)
                            .addComponent(jTextField5)
                            .addComponent(jTextField6, javax.swing.GroupLayout.PREFERRED_SIZE, 300, javax.swing.GroupLayout.PREFERRED_SIZE)))
                    .addGroup(layout.createSequentialGroup()
                        .addComponent(jButton1)
                        .addGap(18, 18, 18)
                        .addComponent(jButton2)
                        .addGap(18, 18, 18)
                        .addComponent(jButton3))
                    .addGroup(layout.createSequentialGroup()
                        .addComponent(jLabel7)
                        .addGap(36, 36, 36)
                        .addComponent(jTextField7)))
                .addContainerGap(19, Short.MAX_VALUE))
        );
        layout.setVerticalGroup(
            layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
            .addGroup(layout.createSequentialGroup()
                .addGap(17, 17, 17)
                .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.BASELINE)
                    .addComponent(jLabel1)
                    .addComponent(jTextField1, javax.swing.GroupLayout.PREFERRED_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.PREFERRED_SIZE))
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.RELATED)
                .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.BASELINE)
                    .addComponent(jLabel2)
                    .addComponent(jTextField2, javax.swing.GroupLayout.PREFERRED_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.PREFERRED_SIZE))
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.RELATED)
                .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.BASELINE)
                    .addComponent(jLabel3)
                    .addComponent(jTextField3, javax.swing.GroupLayout.PREFERRED_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.PREFERRED_SIZE))
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.RELATED)
                .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.BASELINE)
                    .addComponent(jLabel4)
                    .addComponent(jTextField4, javax.swing.GroupLayout.PREFERRED_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.PREFERRED_SIZE))
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.RELATED)
                .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.BASELINE)
                    .addComponent(jLabel5)
                    .addComponent(jTextField5, javax.swing.GroupLayout.PREFERRED_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.PREFERRED_SIZE))
                .addPreferredGap(javax.swing.LayoutStyle.ComponentPlacement.RELATED)
                .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.BASELINE)
                    .addComponent(jLabel6)
                    .addComponent(jTextField6, javax.swing.GroupLayout.PREFERRED_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.PREFERRED_SIZE))
                .addGap(18, 18, 18)
                .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.BASELINE)
                    .addComponent(jButton1)
                    .addComponent(jButton2)
                    .addComponent(jButton3))
                .addGap(18, 18, 18)
                .addGroup(layout.createParallelGroup(javax.swing.GroupLayout.Alignment.BASELINE)
                    .addComponent(jLabel7)
                    .addComponent(jTextField7, javax.swing.GroupLayout.PREFERRED_SIZE, javax.swing.GroupLayout.DEFAULT_SIZE, javax.swing.GroupLayout.PREFERRED_SIZE))
                .addGap(18, 18, 18)
                .addComponent(jScrollPane1, javax.swing.GroupLayout.PREFERRED_SIZE, 180, javax.swing.GroupLayout.PREFERRED_SIZE)
                .addContainerGap(17, Short.MAX_VALUE))
        );

        pack();
    }// </editor-fold>//GEN-END:initComponents

    // --- EVENT HANDLERS ---
    
    // Event untuk Tombol Simpan (jButton1)
    private void jButton1ActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_jButton1ActionPerformed
        simpanRencana();
        loadDataRencana("");
        clearFields();
    }//GEN-LAST:event_jButton1ActionPerformed

    // Event untuk Tombol Ubah (jButton2)
    private void jButton2ActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_jButton2ActionPerformed
        ubahRencana();
        loadDataRencana("");
        clearFields();
    }//GEN-LAST:event_jButton2ActionPerformed

    // Event untuk Tombol Hapus (jButton3)
    private void jButton3ActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_jButton3ActionPerformed
        hapusRencana();
        loadDataRencana("");
        clearFields();
    }//GEN-LAST:event_jButton3ActionPerformed

    // Event untuk Klik Tabel (jTable1)
    private void jTable1MouseClicked(java.awt.event.MouseEvent evt) {//GEN-FIRST:event_jTable1MouseClicked
        int baris = jTable1.getSelectedRow();
        if (baris == -1) return;

        String id = modelTabel.getValueAt(baris, 0).toString();
        String program = modelTabel.getValueAt(baris, 1).toString();
        String jenis = modelTabel.getValueAt(baris, 2).toString();
        String kategori = modelTabel.getValueAt(baris, 3).toString();
        String lokasi = modelTabel.getValueAt(baris, 4).toString();
        String alamat = modelTabel.getValueAt(baris, 5).toString(); // <-- Mengambil alamat

        jTextField1.setText(id);
        jTextField2.setText(program);
        jTextField3.setText(jenis);
        jTextField4.setText(kategori);
        jTextField5.setText(lokasi);
        jTextField6.setText(alamat); // <-- Menampilkan alamat
        
        jTextField1.setEnabled(false); // Nonaktifkan field ID setelah dipilih
    }//GEN-LAST:event_jTable1MouseClicked

    // Event untuk Kotak Cari (jTextField7)
    private void jTextField7KeyReleased(java.awt.event.KeyEvent evt) {//GEN-FIRST:event_jTextField7KeyReleased
        String keyword = jTextField7.getText();
        loadDataRencana(keyword);
    }//GEN-LAST:event_jTextField7KeyReleased

    /**
     * @param args the command line arguments
     */
    public static void main(String args[]) {
        /* Set the Nimbus look and feel */
        //<editor-fold defaultstate="collapsed" desc=" Look and feel setting code (optional) ">
        /* If Nimbus (introduced in Java SE 6) is not available, stay with the default look and feel.
         * For details see http://download.oracle.com/javase/tutorial/uiswing/lookandfeel/plaf.html 
         */
        try {
            for (javax.swing.UIManager.LookAndFeelInfo info : javax.swing.UIManager.getInstalledLookAndFeels()) {
                if ("Nimbus".equals(info.getName())) {
                    javax.swing.UIManager.setLookAndFeel(info.getClassName());
                    break;
                }
            }
        } catch (ClassNotFoundException ex) {
            java.util.logging.Logger.getLogger(FrameRencanaPembangunan.class.getName()).log(java.util.logging.Level.SEVERE, null, ex);
        } catch (InstantiationException ex) {
            java.util.logging.Logger.getLogger(FrameRencanaPembangunan.class.getName()).log(java.util.logging.Level.SEVERE, null, ex);
        } catch (IllegalAccessException ex) {
            java.util.logging.Logger.getLogger(FrameRencanaPembangunan.class.getName()).log(java.util.logging.Level.SEVERE, null, ex);
        } catch (javax.swing.UnsupportedLookAndFeelException ex) {
            java.util.logging.Logger.getLogger(FrameRencanaPembangunan.class.getName()).log(java.util.logging.Level.SEVERE, null, ex);
        }
        //</editor-fold>

        /* Create and display the form */
        java.awt.EventQueue.invokeLater(new Runnable() {
            public void run() {
                new FrameRencanaPembangunan().setVisible(true);
            }
        });
    }

    // Variables declaration - do not modify//GEN-BEGIN:variables
    private javax.swing.JButton jButton1;
    private javax.swing.JButton jButton2;
    private javax.swing.JButton jButton3;
    private javax.swing.JLabel jLabel1;
    private javax.swing.JLabel jLabel2;
    private javax.swing.JLabel jLabel3;
    private javax.swing.JLabel jLabel4;
    private javax.swing.JLabel jLabel5;
    private javax.swing.JLabel jLabel6;
    private javax.swing.JLabel jLabel7;
    private javax.swing.JScrollPane jScrollPane1;
    private javax.swing.JTable jTable1;
    private javax.swing.JTextField jTextField1;
    private javax.swing.JTextField jTextField2;
    private javax.swing.JTextField jTextField3;
    private javax.swing.JTextField jTextField4;
    private javax.swing.JTextField jTextField5;
    private javax.swing.JTextField jTextField6;
    private javax.swing.JTextField jTextField7;
    // End of variables declaration//GEN-END:variables
}