<%-- 
    Document   : daftareksperimen
    Created on : 14 Dec 2026, 14.13.47
    Author     : andit
--%>

<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Daftar Eksperimen</title>
    </head>
    <body>
        <h2>Daftar Eksperimen</h2>
        <%
            JDBC db = new JDBC();
            if (db.isConnected) {
                // 1) Statistik via SQL (dibaca dulu sebelum query berikutnya,
                //    karena satu Statement hanya menyimpan satu ResultSet)
                ResultSet st = db.getData("select count(*) as total, avg(akurasi) as rata, max(akurasi) as tertinggi from eksperimen");
                int total = 0;
                double rata = 0, tertinggi = 0;
                if (st != null && st.next()) {
                    total = st.getInt("total");
                    rata = st.getDouble("rata");
                    tertinggi = st.getDouble("tertinggi");
                }
        %>
        <p>
            Jumlah total eksperimen: <b><%= total %></b><br />
            Rata-rata akurasi: <b><%= String.format(java.util.Locale.US, "%.2f", rata) %>%</b><br />
            Akurasi tertinggi: <b><%= tertinggi %>%</b>
        </p>

        <p><a href="tambaheksperimen.jsp">+ Tambah Eksperimen</a></p>

        <table border="1" cellpadding="6" cellspacing="0">
            <tr>
                <th>ID</th>
                <th>Nama Model</th>
                <th>Algoritma</th>
                <th>Akurasi (%)</th>
                <th>Status</th>
                <th>Aksi</th>
            </tr>
            <%
                // 2) Data tabel
                ResultSet rs = db.getData("select * from eksperimen");
                while (rs != null && rs.next()) {
                    double akurasi = rs.getDouble("akurasi");
                    String status = (akurasi >= 80) ? "Baik" : "Perlu Ditingkatkan";
                    out.print("<tr>");
                    out.print("<td>" + rs.getInt("id") + "</td>");
                    out.print("<td>" + rs.getString("nama_model") + "</td>");
                    out.print("<td>" + rs.getString("algoritma") + "</td>");
                    out.print("<td>" + akurasi + "</td>");
                    out.print("<td>" + status + "</td>");
                    out.print("<td><a href='editeksperimen.jsp?id=" + rs.getInt("id") + "'>Update</a></td>");
                    out.print("</tr>");
                }
                db.disconnect();
            %>
        </table>
        <%
            } else {
                out.print("<p>" + db.message + "</p>");
            }
        %>
    </body>
</html>