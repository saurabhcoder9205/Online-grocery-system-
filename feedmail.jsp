<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
<title>Online Grocery Shopping</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
</head>
<body>
<h1>Feedback</h1>
<%@ page import="java.util.*,javax.mail.*" %>
<%@ page import="javax.mail.internet.*" %>
<%
final String to = "prateeksingh825@gmail.com"; final String subject = request.getParameter("sub"); final String messg = request.getParameter("mess"); final String from = request.getParameter("mail"); final String pass = "Sanket825@asha";
String host = "smtp.gmail.com";

Properties props = new Properties(); props.put("mail.smtp.host", host); props.put("mail.transport.protocol", "smtp"); props.put("mail.smtp.auth", "true"); props.put("mail.smtp.starttls.enable", "true"); props.put("mail.user", from); props.put("mail.password",pass); props.put("mail.port","587");

Session mailSession = Session.getInstance(props, new javax.mail.Authenticator() { @Override
protected PasswordAuthentication getPasswordAuthentication() {

return new PasswordAuthentication(to, pass);
}
});

try {
MimeMessage message = new MimeMessage(mailSession); message.setFrom(new InternetAddress(from)); message.addRecipient(Message.RecipientType.TO, new InternetAddress(to)); message.setSubject(subject);
message.setText(messg);
 
Transport transport = mailSession.getTransport(); transport.connect();
transport.sendMessage(message, message.getRecipients(Message.RecipientType.TO)); transport.close();
out.println("Your message sent successfully.	");

} catch(MessagingException mex){ mex.printStackTrace();
out.println(mex);
}
%>
</body>
</html>
