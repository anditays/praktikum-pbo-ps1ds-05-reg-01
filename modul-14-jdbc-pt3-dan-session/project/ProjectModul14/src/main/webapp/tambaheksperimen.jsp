<%-- 
    Document   : tambaheksperimen
    Created on : 14 Dec 2026, 14.11.53
    Author     : andit
--%>

<<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Tambah Eksperimen</title>
    </head>
    <body>
        <h2>Form Tambah Eksperimen</h2>
        <% if (request.getParameter("error") != null) { %>
            <p style="color:red">Data tidak valid. Akurasi harus angka 0 - 100 dan semua kolom wajib diisi.</p>
        <% } %>
        <form method="post" action="EksperimenServlet">
            Nama Model: <input type="text" name="nama_model" maxlength="50" required /><br /><br />
            Algoritma: <input type="text" name="algoritma" maxlength="30" required /><br /><br />
            Akurasi (%): <input type="text" name="akurasi" required /><br /><br />
            <input type="submit" value="Tambah" />
        </form>
        <br />
        <a href="daftareksperimen.jsp">&larr; Kembali ke Daftar Eksperimen</a>
    </body>
</html>