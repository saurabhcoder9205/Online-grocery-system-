<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
<title>Online Grocery Shopping</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<script>
function show()
{
if (confirm("Invalid Card Details"))
{
window.location="payment.jsp";
}
else
{
window.location="Receipt.jsp";
}
}
</script>
</head>
<body>
<%@page import="java.sql.*" %>
<%!int transid,amt,cno,cv; String ctype,bank,holdernm,vu; ResultSet r; %>
<%
java.util.Date today = new java.util.Date();
Date cDate = new java.sql.Date(today.getTime());

transid=Integer.parseInt(request.getParameter("txttrans")); amt=Integer.parseInt(request.getParameter("txtamt")); cno=Integer.parseInt(request.getParameter("txtcardno")); ctype=request.getParameter("txtctype"); bank=request.getParameter("banknm"); cv=Integer.parseInt(request.getParameter("txtcvv")); holdernm=request.getParameter("txtchname"); vu=request.getParameter("txtvupto");
//	try{
Class.forName("oracle.jdbc.driver.OracleDriver"); Connection con =
DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","grocery", "grocery");
String qry = "select * from banktable where cardno="+cno+"and cardtype="+"'"+ctype+"'"+"and bankname="+"'"+bank+"'"+"and cvv="+cv+"and holdername="+"'"+holdernm+"'"+"and balance>="+amt+"and validupto="+"'"+vu+"'";
PreparedStatement ps = con.prepareStatement(qry); r=ps.executeQuery();
if(!r.next())
 
{ %>
<script> show();
</script>
<%
}
else{
int custid=Integer.parseInt(session.getAttribute("cid").toString()); String qry1="insert into payment values(?,?,?,?,?,?,?)"; PreparedStatement ps1=con.prepareStatement(qry1); ps1.setInt(1, transid);
ps1.setInt(2, amt); ps1.setInt(3, custid);
ps1.setString(4, cDate.toString()); ps1.setInt(5, cno); ps1.setString(6, ctype); ps1.setString(7, bank);
int x = ps1.executeUpdate(); if(x==1){
String qry2="select * from cartdetails where custid=?"; PreparedStatement ps2=con.prepareStatement(qry2); ps2.setInt(1,custid);
ResultSet rs2=ps2.executeQuery(); while(rs2.next())
{
String qry3="insert into orderdetails values(?,?,?,?,?,?,?,?,?)"; PreparedStatement ps3=con.prepareStatement(qry3); ps3.setInt(1, transid);
ps3.setString(2, cDate.toString()); ps3.setInt(3, custid);
ps3.setInt(4, rs2.getInt("prodid")); ps3.setString(5, rs2.getString("prodnm")); ps3.setInt(6, rs2.getInt("price")); ps3.setString(7, rs2.getString("description")); ps3.setInt(8, rs2.getInt("qty")); ps3.setString(9, "Pending");
int y = ps3.executeUpdate(); if(y==1)
{
String qry4="delete from cartdetails where custid=?"; PreparedStatement ps4=con.prepareStatement(qry4); ps4.setInt(1, custid);
int z=ps4.executeUpdate();
}
}
}
}
 
%>
<table>
<tr>
<td><h1>Thank You For Making Payment</h1></td>
</tr>
<tr>
<td><h3>Payment Receipt</h3></td>
</tr>
<tr>
<td>Transaction ID</td>
<td><% out.println(transid); %></td>
</tr>
<tr>
<td>Amount</td>
<td><% out.println(amt); %></td>
</tr>
<tr>
<td>CardNo</td>
<td><% out.println(cno); %></td>
</tr>
<tr>
<td>Bank Name</td>
<td><% out.println(bank); %></td>
</tr>
<tr>
<td>Payment Date</td>
<td><%

out.println(cDate);
%>
</td>
</tr>
<tr>
<td><input type="button" value="PRINT" onclick="window.print()"></td>
</tr>
</table>
<%
//	}catch(Exception ex)
//	{
//	out.println(ex);
//	}
%>
</body>
</html>
