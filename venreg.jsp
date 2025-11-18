<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
<title>Online Grocery Shopping</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
</head>
<body>
<%@page import="java.io.*,java.sql.*" %>
<%! int vid; String vnm, vemail, vphono, vaddr, pan, vgst, vpass; %>
<%
try{
vid = Integer.parseInt(request.getParameter("txtvendid")); vnm = request.getParameter("txtvname");
vemail = request.getParameter("txtvemail"); vphono = request.getParameter("txtvphno"); vaddr = request.getParameter("txtvaddr"); pan = request.getParameter("txtpan");
vgst = request.getParameter("txtgst"); vpass = request.getParameter("txtvpass");
Class.forName("oracle.jdbc.driver.OracleDriver"); Connection con =
DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","grocery", "grocery"); String qry = "insert into vendorregisteration values(?, ?, ?, ?, ?, ?, ?, ?)"; PreparedStatement ps = con.prepareStatement(qry);
ps.setInt(1, vid); ps.setString(2, vnm); ps.setString(3, vemail); ps.setString(4, vphono); ps.setString(5, vaddr); ps.setString(6, pan); ps.setString(7, vgst); ps.setString(8, vpass); ps.executeUpdate();
response.sendRedirect("vendorLogin.jsp"); ps.close();
con.close();
}
catch(Exception ex){ out.println(ex);
}
%>
</body>
</html>
