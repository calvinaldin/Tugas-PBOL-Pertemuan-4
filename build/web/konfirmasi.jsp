<%@page import="java.sql.*"%>
<%@ include file="koneksi.jsp" %>

<%
    int nopesanan = Integer.parseInt(request.getParameter("nopesanan"));

    PreparedStatement ps = conn.prepareStatement(
            "SELECT p.nopesanan, p.tanggal, pr.nama_produk, d.jumlah, d.harga, d.subtotal, p.total_harga "
            + "FROM pesanan p "
            + "JOIN detail_pesanan d ON p.nopesanan = d.nopesanan "
            + "JOIN produk pr ON d.noproduct = pr.noproduct "
            + "WHERE p.nopesanan=?"
    );

    ps.setInt(1, nopesanan);
    ResultSet rs = ps.executeQuery();
%>

<html>
    <head>
        <title>Konfirmasi Pesanan</title>
    </head>
    <body>

        <h2>Konfirmasi Pesanan</h2>

        <table border="1">
            <tr>
                <th>No Pesanan</th>
                <th>Tanggal</th>
                <th>Produk</th>
                <th>Jumlah</th>
                <th>Harga</th>
                <th>Subtotal</th>
                <th>Total</th>
            </tr>

            <%
                while (rs.next()) {
            %>
            <tr>
                <td><%=rs.getInt("nopesanan")%></td>
                <td><%=rs.getTimestamp("tanggal")%></td>
                <td><%=rs.getString("nama_produk")%></td>
                <td><%=rs.getInt("jumlah")%></td>
                <td><%=rs.getDouble("harga")%></td>
                <td><%=rs.getDouble("subtotal")%></td>
                <td><%=rs.getDouble("total_harga")%></td>
            </tr>
            <%
                }
            %>

        </table>

    </body>
</html>