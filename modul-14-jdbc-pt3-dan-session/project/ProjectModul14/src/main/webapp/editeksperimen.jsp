<%-- 
    Document   : editeksperimen
    Created on : 14 Dec 2026, 14.15.20
    Author     : andit
--%>

<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String id = "";
    String namaModel = "";
    String algoritma = "";
    String akurasi = "";
    String pesan = "";

    JDBC db = new JDBC();
    if (db.isConnected) {
        try {
            int idInt = Integer.parseInt(request.getParameter("id"));
            id = String.valueOf(idInt);
            ResultSet rs = db.getData("select * from eksperimen where id = " + idInt);
            if (rs != null && rs.next()) {
                namaModel = rs.getString("nama_model");
                algoritma = rs.getString("algoritma");
                akurasi = String.valueOf(rs.getDouble("akurasi"));
            } else {
                pesan = "Data tidak ditemukan.";
            }
        } catch (NumberFormatException e) {
            pesan = "ID tidak valid.";
        }
        db.disconnect();
    } else {
        pesan = db.message;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Eksperimen</title>
    </head>
    <body>
        <h2>Form Ubah Eksperimen</h2>
        <% if (request.getParameter("error") != null) { %>
            <p style="color:red">Data tidak valid. Akurasi harus angka 0 - 100 dan semua kolom wajib diisi.</p>
        <% } %>
        <% if (!pesan.isEmpty()) { %>
            <p style="color:red"><%= pesan %></p>
        <% } %>
        <form method="post" action="EksperimenServlet?m=upd&id=<%= id %>">
            Nama Model: <input type="text" name="nama_model" maxlength="50" value="<%= namaModel %>" required /><br /><br />
            Algoritma: <input type="text" name="algoritma" maxlength="30" value="<%= algoritma %>" required /><br /><br />
            Akurasi (%): <input type="text" name="akurasi" value="<%= akurasi %>" required /><br /><br />
            <input type="submit" value="Simpan" />
        </form>
        <br />
        <a href="daftareksperimen.jsp">&larr; Kembali ke Daftar Eksperimen</a>
    </body>
</html>
