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
	<h1>개시물 작성</h1>
</header>

<div>
	로그인 정보: ${sessionScope.div_nick }
	로그인 정보: ${sessionScope.nick }
</div>
<nav>
	<a href="lookUp.jsp">개시글 조회(수정, 삭제)</a>
</nav>

<div>
	<form action="writerServlet" method="POST" >
		<input type="text" name="title" placeholder="제목">
		<hr>
		<textarea rows="25" cols="50" name="texts" placeholder="당신의 생각을 자유롭게 표현하세요!"></textarea>
		<hr>
		<input type="submit" value="등록">
	</form>
</div>



<script>
	
	

</script>

	
	
</body>
</html>