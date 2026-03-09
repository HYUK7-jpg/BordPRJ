<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<header>
	<h1>로그인</h1>
</header>
<div>
	<form action="loginServlet" method="POST" >
		<input type="text" name="id" placeholder="Id">
		<br>
		<input type="text" name="pw" placeholder="pw">
		<br>
		
		<input type="submit" value="로그인">
	</form>

</div>



	
	
	
</body>
</html>