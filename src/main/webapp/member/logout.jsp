<!-- 예제 8-6 세션 속성을 이용한 로그아웃 처리 -->
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
	session.removeAttribute("userId");
	session.removeAttribute("userName");
	
	response.sendRedirect("login_main.jsp");
%>
