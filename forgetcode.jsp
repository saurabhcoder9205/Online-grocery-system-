<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
<title>Online Grocery Shopping</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
</head>
<body>
<h1>Forget Password</h1>
<%@ page import="java.util.*,javax.mail.*" %>
<%@ page import="javax.mail.internet.*" %>
<%@ page import="java.sql.*" %>
<%! String rmail; %>
<%
try{
rmail=request.getParameter("mail"); Class.forName("oracle.jdbc.driver.OracleDriver"); Connection con =
DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","grocery", "grocery"); String qry="select * from custregisteration where email="+"'"+rmail+"'"; PreparedStatement ps=con.prepareStatement(qry);
ResultSet rs=ps.executeQuery(); if(rs.next())
{
final String messg = "Your Password is "+rs.getString("password"); final String from = "prateeksingh825@gmail.com";
final String pass = "Sanket825@asha"; String host = "smtp.gmail.com"; String to=rmail;
String subject="Password Recovery";
//Creating Properties object Properties props = new Properties(); props.put("mail.smtp.host", host);
props.put("mail.transport.protocol", "smtp"); props.put("mail.smtp.auth", "true"); props.put("mail.smtp.starttls.enable","true"); props.put("mail.user", from); props.put("mail.password", pass); props.put("mail.port", "587");
//Authorized the Session object

Session mailSession = Session.getInstance(props, new javax.mail.Authenticator() {
 

@Override

protected PasswordAuthentication getPasswordAuthentication() {
return new PasswordAuthentication(from, pass);
}
});

//Create a default MimeMessage object.

MimeMessage message = new MimeMessage(mailSession); message.setFrom(new InternetAddress(from)); message.addRecipient(Message.RecipientType.TO,new InternetAddress(to)); message.setSubject(subject);
message.setText(messg);

//Send message
Transport transport = mailSession.getTransport(); transport.connect();
transport.sendMessage(message, message.getRecipients(Message.RecipientType.TO)); transport.close();
out.println("Your Password sent to mail successfully	");
}
else
out.println("EmailID Not Registered");
}catch(MessagingException mex)
{
mex.printStackTrace(); out.println(mex);
}
%>
</body>
</html>
