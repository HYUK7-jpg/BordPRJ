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
	<form id="frm" action="index.jsp" method="POST">
		<input type="text" name="id" placeholder="Id">
		<br>
		<input type="text" name="pw" placeholder="pw">
		<br>
		
		<input type="submit" value="로그인">
	</form>

</div>
<div id="오류 메세지"></div>
<script>
	const frm = document.querySelector("#frm");
	const id = document.querySelector('input[name="id"]');
	const pw = document.querySelector('input[name="pw"]');
	frm.addEventListener("submit",(evt) => {
		evt.preventDefault();
		const data = "id=" + id.value + "&pw=" + pw.value;
		console.log(data);
		const xhr = new XMLHttpRequest();
		xhr.onload = function(){
			const ans = xhr.responseText;
			console.log(ans);
			if (ans !== null && ans !== 'null'){
				alert("로그인 성공"+ans);
				frm.submit();
			}else{
				alert("로그인에 실패했습니다."+ans);
			}
		}
		xhr.open("POST","loginServlet");
		xhr.setRequestHeader("Content-Type","application/x-www-form-urlencoded");
		xhr.send(data);
	});


</script>

	
	
	
</body>
</html>