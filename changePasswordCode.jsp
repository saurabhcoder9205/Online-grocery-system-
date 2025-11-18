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
String cpwd,npwd; int custid;

cpwd=request.getParameter("txtpwd"); npwd=request.getParameter("txtnpwd"); custid=Integer.parseInt(session.getAttribute("cid").toString()); Class.forName("oracle.jdbc.driver.OracleDriver");
Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","grocery", "grocery");
String qry="Update CUSTREGISTERATION set PASSWORD=? where custid="+custid+"and password="+"'"+cpwd+"'";
PreparedStatement ps=con.prepareStatement(qry); ps.setString(1,npwd);
int r=ps.executeUpdate(); if(r==1)
{
%>

<div>
<table>
<td>
<%=" Password Changed Successfully"%>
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
 
<%="Wrong Current Password"%>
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
