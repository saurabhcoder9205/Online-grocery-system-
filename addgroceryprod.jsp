<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
<title>Online Grocery Shopping</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
</head>
<body>
<%@page import="java.io.*,java.sql.*,java.util.*,org.apache.commons.fileupload.disk.DiskFileItemFactory,org. apache.commons.fileupload.servlet.ServletFileUpload,org.apache.commons.fileupload.FileItem"  %>
<%! String pic,nm,desc; int pid, pric; %>
<%
try
{
DiskFileItemFactory factory = new DiskFileItemFactory(); ServletFileUpload sfu = new ServletFileUpload(factory);

if(!ServletFileUpload.isMultipartContent(request)) { out.println("Sorry! No File Selected");
return;
}

//parse request
List items = sfu.parseRequest(request);

FileItem prod = (FileItem) items.get(0); String prodid = prod.getString();
pid = Integer.parseInt(prodid);

FileItem name = (FileItem) items.get(1); String nm = name.getString();

FileItem pr = (FileItem) items.get(2); String pri = pr.getString();
pric = Integer.parseInt(pri);

FileItem des = (FileItem) items.get(3); String desc = des.getString();

FileItem file = (FileItem) items.get(4);
Class.forName("oracle.jdbc.driver.OracleDriver"); Connection con =
DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","grocery", "grocery");
 

String qry="insert into grocery values(?,?,?,?,?)"; PreparedStatement ps = con.prepareStatement(qry); ps.setInt(1,pid);
ps.setString(2,nm); ps.setInt(3,pric); ps.setString(4,desc);
ps.setBinaryStream(5,file.getInputStream(), (int)file.getSize()); ps.executeUpdate();
out.println("Record Saved");

}catch(Exception ex){ out.println(ex);
}
%>
</body>
</html>
