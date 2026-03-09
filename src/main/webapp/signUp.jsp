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
	<h1>회원 등록</h1>
</header>
<hr>
<div>
	<form action="signUpServlet" method="POST" >
		<input type="text" name="id" placeholder="Id" >
		<br>
		<input type="text" name="pw" placeholder="pw" required>
		<br>
		<input type="text" name="nick" placeholder="별명을 적어주세요" required>
		<button onclick="f()">닉네임 중복검사</button>
		<br>
		<hr>
		<p>개인정보 보호를 위해 가급적 실명이나 민감한 정보는 기입하지 마시기 바랍니다.</p>
		<hr>
		<input type="submit" value="등록">
	</form>
</div>

<script>
	function f(){
		alert("버튼작동");
		
	}

</script>


</body>
</html>