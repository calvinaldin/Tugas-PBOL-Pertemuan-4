<%@page import="java.sql.*"%>
<%@ include file="koneksi.jsp" %>

<html>
    <head>
        <title>Form Order</title>
    </head>
    <body>

        <h2>Form Pemesanan Produk</h2>

        <form action="prosesOrder.jsp" method="post">

            Produk:
            <select name="noproduct">
                <%
                    Statement st = conn.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM produk");

                    while (rs.next()) {
                %>
                <option value="<%=rs.getInt("noproduct")%>">
                    <%=rs.getString("nama_produk")%> - Rp <%=rs.getDouble("harga")%>
                </option>
                <%
                    }
                %>
            </select>
            <br><br>

            Jumlah:
            <input type="number" name="jumlah" required>
            <br><br>

            Alamat:
            <textarea name="alamat" required></textarea>
            <br><br>

            Jenis Pengiriman:
            <select name="pengiriman">
                <option value="JNE">JNE</option>
                <option value="J&T">J&T</option>
                <option value="SiCepat">SiCepat</option>
            </select>
            <br><br>

            <input type="submit" value="Pesan">

        </form>

    </body>
</html>