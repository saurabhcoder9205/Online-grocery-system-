<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
<title>Online Grocery Shopping</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
</head>
<body>
<%@page import="java.sql.*"%>
<%
try {
String stus, prnm; int ordid;

ordid=Integer.parseInt(request.getParameter("txtorderno")); stus=request.getParameter("status"); prnm=request.getParameter("txtprnm"); Class.forName("oracle.jdbc.driver.OracleDriver");  Connection con =
DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","grocery", "grocery");
String qry="Update orderdetails set status=? where orderno="+ordid+"and prodnm="+"'"+prnm+"'";;
PreparedStatement ps=con.prepareStatement(qry); ps.setString(1,stus);
int r=ps.executeUpdate(); if(r==1)
{
%>

<div>
<table>
<td>
<%="Status Changed Successfully"%>
</td>
</table>
</div>

<%
}
else
{
%>
<div>
<table>
<td>
 
<%="Wrong Order No"%>
</td>
</table>
</div>
<%
}
}
catch(Exception ex)
{
out.println(ex);
}
%>

</body>
</html>
