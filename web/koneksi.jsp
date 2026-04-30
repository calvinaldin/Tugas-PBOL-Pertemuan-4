<%@page import="java.sql.*"%>
<%
    Connection conn = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/simpelanggan";
        String user = "root";
        String pass = "";

        conn = DriverManager.getConnection(url, user, pass);
    } catch (Exception e) {
        out.println("Koneksi gagal: " + e.getMessage());
    }
%>