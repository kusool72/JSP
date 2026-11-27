<!-- try-with-resources를 사용하지 않은 데이터베이스 서버 접속 예제 -->
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
</head>
<body>

<%
	Connection conn = null;
	
	Class.forName("com.mysql.cj.jdbc.Driver");
	try {
		conn = DriverManager.getConnection(
			"jdbc:mysql://localhost:3306/jspdb",
			"root",
			"misi00!!");
		
		out.println("DB 접속 성공!");
		
	} catch(Exception e) {
		e.printStackTrace();
	} finally {
		if (conn != null)
			conn.close();
	}
%>

</body>
</html>