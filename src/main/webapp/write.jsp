<!-- 예제 9-3 글쓰기 화면 -->
<!-- 예제 9-8 완성된 글쓰기/수정 페이지 -->
<!-- 예제 10-6 DAO를 사용하도록 수정된 글쓰기/수정 페이지 -->
<!-- 예제 11-5 EL을 사용하여 수정된 글 쓰기 및 수정 페이지 -->
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.board.db.*" %>

<%
	// 글 번호 값 얻기, 주어지지 않았으면 0으로 설정
	String tmp = request.getParameter("num");
	int num = (tmp != null && tmp.length() > 0) ? Integer.parseInt(tmp)
												: 0;

	// 새 글쓰기 모드를 가정하고 시작
	BoardDto dto = new BoardDto();
	String action = "insert.jsp";
	
	// 글 번호가 주어졌으면 수정 모드
	if (num > 0) {
		dto = new BoardDao().selectOne(num, false);
		action = "update.jsp?num=" + num;
	}

	// DTO 객체와 form의 action을 request에 등록
	request.setAttribute("msg", dto);
	request.setAttribute("action", action);
%>

<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<style>
		table { width: 680px; text-align: center; }
		th { width:100px; background-color: cyan; }
		input[type=text], textarea { width:100%; }
	</style>
</head>
<body>

<form action="${action}" method="post">
	<table>
		<tr>
			<td>제목</td>
			<td><input type="text" name="title" maxlength="80"
				value="${msg.title}"></td>
		</tr>
		<tr>
			<td>작성자</td>
			<td><input type="text" name="writer" maxlength="20"
				value="${msg.writer}"></td>
		</tr>
		<tr>
			<td>내용</td>
			<td><textarea name="content" rows="10">${msg.content}</textarea></td>
		</tr>
	</table>
	
	<br>
	<input type="submit" value="저장">
	<input type="button" value="취소" ㅐonclick="history.back()">
</form>

</body>
</html>