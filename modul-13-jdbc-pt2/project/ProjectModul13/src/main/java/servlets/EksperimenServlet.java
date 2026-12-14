/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlets;

import classes.JDBC;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "EksperimenServlet", urlPatterns = {"/EksperimenServlet"})
public class EksperimenServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String menu = request.getParameter("m");
        boolean isUpdate = "upd".equals(menu);

        // Ambil & bersihkan input
        String namaModel = request.getParameter("nama_model");
        String algoritma = request.getParameter("algoritma");
        String akurasiStr = request.getParameter("akurasi");
        namaModel = (namaModel == null) ? "" : namaModel.trim();
        algoritma = (algoritma == null) ? "" : algoritma.trim();
        akurasiStr = (akurasiStr == null) ? "" : akurasiStr.trim().replace(',', '.');

        // Tentukan halaman form untuk kembali jika validasi gagal
        int id = 0;
        String halamanForm = "tambaheksperimen.jsp?error=1";
        if (isUpdate) {
            try {
                id = Integer.parseInt(request.getParameter("id"));
            } catch (NumberFormatException e) {
                response.sendRedirect("daftareksperimen.jsp");
                return;
            }
            halamanForm = "editeksperimen.jsp?id=" + id + "&error=1";
        }

        // Validasi sederhana: akurasi harus angka 0 - 100
        double akurasi;
        try {
            akurasi = Double.parseDouble(akurasiStr);
        } catch (NumberFormatException e) {
            response.sendRedirect(halamanForm);
            return;
        }
        boolean akurasiValid = akurasi >= 0 && akurasi <= 100; // NaN otomatis false
        boolean teksValid = !namaModel.isEmpty() && namaModel.length() <= 50
                && !algoritma.isEmpty() && algoritma.length() <= 30;

        if (!akurasiValid || !teksValid) {
            response.sendRedirect(halamanForm);   // data TIDAK disimpan
            return;
        }

        // Escape tanda kutip agar query tidak rusak
        namaModel = namaModel.replace("'", "''");
        algoritma = algoritma.replace("'", "''");

        JDBC db = new JDBC();
        if (db.isConnected) {
            if (isUpdate) {
                db.runQuery("update eksperimen set nama_model = '" + namaModel
                        + "', algoritma = '" + algoritma
                        + "', akurasi = " + akurasi
                        + " where id = " + id);
            } else {
                db.runQuery("insert into eksperimen (nama_model, algoritma, akurasi) values ('"
                        + namaModel + "', '" + algoritma + "', " + akurasi + ")");
            }
            db.disconnect();
        }
        response.sendRedirect("daftareksperimen.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}