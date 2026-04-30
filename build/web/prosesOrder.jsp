<%@page import="java.sql.*"%>
<%@ include file="koneksi.jsp" %>

<%
    int noproduct = Integer.parseInt(request.getParameter("noproduct"));
    int jumlah = Integer.parseInt(request.getParameter("jumlah"));
    String alamat = request.getParameter("alamat");
    String pengiriman = request.getParameter("pengiriman");

    // Ambil harga produk
    PreparedStatement ps1 = conn.prepareStatement("SELECT * FROM produk WHERE noproduct=?");
    ps1.setInt(1, noproduct);
    ResultSet rs = ps1.executeQuery();

    double harga = 0;

    if (rs.next()) {
        harga = rs.getDouble("harga");
    }

    double subtotal = harga * jumlah;

    // Simpan ke tabel pesanan
    PreparedStatement ps2 = conn.prepareStatement(
            "INSERT INTO pesanan (alamat_pengiriman, jenis_pengiriman, total_harga) VALUES (?, ?, ?)",
            Statement.RETURN_GENERATED_KEYS
    );

    ps2.setString(1, alamat);
    ps2.setString(2, pengiriman);
    ps2.setDouble(3, subtotal);
    ps2.executeUpdate();

    // Ambil ID pesanan
    ResultSet rsKey = ps2.getGeneratedKeys();
    int nopesanan = 0;

    if (rsKey.next()) {
        nopesanan = rsKey.getInt(1);
    }

    // Simpan ke detail pesanan
    PreparedStatement ps3 = conn.prepareStatement(
            "INSERT INTO detail_pesanan (nopesanan, noproduct, jumlah, harga, subtotal) VALUES (?, ?, ?, ?, ?)"
    );

    ps3.setInt(1, nopesanan);
    ps3.setInt(2, noproduct);
    ps3.setInt(3, jumlah);
    ps3.setDouble(4, harga);
    ps3.setDouble(5, subtotal);
    ps3.executeUpdate();

    // Redirect ke halaman konfirmasi
    response.sendRedirect("konfirmasi.jsp?nopesanan=" + nopesanan);
%>