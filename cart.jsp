<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
<title>Online Grocery Shopping</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
</head>
<body>
<%@page import="java.io.*,java.sql.*,java.util.*" %>
<%! String pnm,purdate,descr; int prodid,prodprice,q,custid; %>
<%
custid=Integer.parseInt(session.getAttribute("cid").toString()); prodid=Integer.parseInt(request.getParameter("pid")); pnm=request.getParameter("pnm"); prodprice=Integer.parseInt(request.getParameter("pr")); descr=request.getParameter("des"); q=Integer.parseInt(request.getParameter("qty"));

java.util.Date date=new java.util.Date(); purdate=date.toString();
Class.forName("oracle.jdbc.driver.OracleDriver"); Connection con =
DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","grocery", "grocery"); String qry="insert into cartdetails values(?,?,?,?,?,?,?)";
PreparedStatement ps=con.prepareStatement(qry); ps.setInt(1, custid);
ps.setInt(2, prodid); ps.setString(3, pnm); ps.setInt(4, prodprice); ps.setString(5, descr); ps.setInt(6, q); ps.setString(7, purdate); ps.executeUpdate();
out.println("Product has been successfully added to Cart");
%>
</body>
</html>
