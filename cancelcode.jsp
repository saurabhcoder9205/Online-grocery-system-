<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
<title>Online Grocery Shopping</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
</head>
<body>
<%@page import="java.sql.*" %>
<%! int r; ResultSet rs; String reason,cdate; %>
<%
try{
java.util.Date today = new java.util.Date();
Date cdate = new java.sql.Date(today.getTime());

r=Integer.parseInt(request.getParameter("txtorder")); reason=request.getParameter("txtreason"); Class.forName("oracle.jdbc.driver.OracleDriver"); Connection con =
DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","grocery", "grocery"); String qry="select * from orderdetails where orderno=?";
PreparedStatement ps=con.prepareStatement(qry); ps.setInt(1, r);
rs=ps.executeQuery(); while(rs.next())
{
String qry2="insert into canceldetails values(?,?,?)"; PreparedStatement ps2=con.prepareStatement(qry2); ps2.setInt(1, r);
ps2.setString(2, cdate.toString()); ps2.setString(3, reason);
int y=ps2.executeUpdate();
}

String qry3="delete from orderdetails where orderno=?"; PreparedStatement ps3=con.prepareStatement(qry3); ps3.setInt(1, r);
int z=ps3.executeUpdate();
out.println("Your Order is cancelled successfully.");
}
catch(Exception ex)
{
out.println(ex);
}
%>
 
</body>
</html>
