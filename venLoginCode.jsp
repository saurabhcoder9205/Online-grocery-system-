<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
<title>Online Grocery Shopping</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
</head>
<body>
<%@ page import="java.sql.*" %>
<%
try{
String mail,pwd;
ResultSet r;
mail = request.getParameter("txtvemail"); pwd= request.getParameter("txtvpwd");
Class.forName("oracle.jdbc.driver.OracleDriver"); Connection con =
DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","grocery", "grocery");
String qry="select * from vendorregisteration where vemail="+"'"+mail+"'"+" and password="+"'"+pwd+"'";
PreparedStatement ps = con.prepareStatement(qry); r=ps.executeQuery();
if(r.next()){ session.setAttribute("vid",r.getInt("vendorid")); session.setAttribute("vnm",r.getString("vendorname")); response.sendRedirect("vendorhome.jsp");
}else{
%>
<div>
<table>
<td>
<%= "Invalid email or password" %>
</td>
</table>
</div>
<%
}
}
catch(Exception ex){ out.println(ex);
}
%>

</body>
</html>
 