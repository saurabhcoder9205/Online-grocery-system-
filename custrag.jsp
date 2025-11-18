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
<%! int cid; String cnm, cemail, cphno, cdob, cpass; %>
<%
try{
cid = Integer.parseInt(request.getParameter("txtcustid")); cnm = request.getParameter("txtname");
cemail = request.getParameter("txtemail"); cphno = request.getParameter("txtphno"); cdob = request.getParameter("txtdob"); cpass = request.getParameter("txtpass");

Class.forName("oracle.jdbc.driver.OracleDriver"); Connection con =
DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","grocery", "grocery"); String qry = "insert into custregisteration values(?, ?, ?, ?, ?, ?)"; PreparedStatement ps = con.prepareStatement(qry);
ps.setInt(1, cid); ps.setString(2, cnm); ps.setString(3, cemail); ps.setString(4, cphno); ps.setString(5, cdob); ps.setString(6, cpass); ps.executeUpdate();
response.sendRedirect("login.jsp"); ps.close();
con.close();
}
catch(Exception ex){ out.println(ex);
}
%>
</body>
</html>
