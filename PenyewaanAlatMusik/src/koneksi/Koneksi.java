package koneksi;

import java.sql.Connection;
import java.sql.DriverManager;

public class Koneksi {

    private static Connection conn;

    public static Connection getKoneksi() {

        try {

            if (conn == null) {

                String url = "jdbc:mysql://localhost:3306/penyewaan_alat_musik";
                String user = "root";
                String password = "";

                conn = DriverManager.getConnection(
                        url,
                        user,
                        password
                );

                System.out.println("Koneksi berhasil");
            }

        } catch (Exception e) {

            System.out.println("Koneksi gagal: " + e.getMessage());
        }

        return conn;
    }
}