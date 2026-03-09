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
	<form id="foorm" action="signUpServlet" method="POST" >
		<input type="text" name="id" placeholder="Id" required>
		<button type="button" onclick="f1()">아이디 중복검사</button>
		<br>
		<input type="text" name="pw" placeholder="pw" required>
		<br>
		<input type="text" name="nick" placeholder="별명을 적어주세요" required>
		<button type="button" onclick="f2()">닉네임 중복검사</button>
		<br>
		<hr>
		<p>개인정보 보호를 위해 가급적 실명이나 민감한 정보는 기입하지 마시기 바랍니다.</p>
		<hr>
		<input type="submit" value="등록">
	</form>
</div>

<script>
	let gate1 = false;
	let gate2 = false;
	const foorm = document.querySelector("#foorm");
	
	foorm.addEventListener("submit", (evt)=>{
		evt.preventDefault();
		if (gate1 == false){
			alert("ID 중복검사를 확인해주세요");
			return;
		}
		if (gate2 == false){
			alert("닉네임 중복검사를 확인해주세요");
			return;
		}
		alert("회원등록 완료, 로그인 페이지로 전환합니다.");
		foorm.submit();
	});
	
	
	
	
	function f1(){
		alert("중복검사 확인중...");
		const id = document.querySelector("input[name='id']");
		const data1 = "id="+id.value;
		const xhr = new XMLHttpRequest();
		xhr.onload = function(){
			const ans = xhr.responseText;
			console.log(ans);
			
			if (ans !== null && ans !== 'null'){
				
				alert("사용가능한 아이디");
				gate1 = true;
				console.log(gate1);
			}else{
				alert("다른 아이디를 입력해주세요");
				console.log(gate1);
			}
			
		}
		xhr.open("POST","IdCheckServlet");
		xhr.setRequestHeader("Content-Type","application/x-www-form-urlencoded");
		xhr.send(data1);
	}
	
	function f2(){
		alert("버튼작동");
		const nick = document.querySelector("input[name='nick']");
		const data2 = "nick="+nick.value;
		const xhr = new XMLHttpRequest();
		xhr.onload = function(){
			const ans = xhr.responseText;
			console.log(ans);
			
			if (ans !== null && ans !== 'null'){
				alert("사용가능한 닉네임");
				gate2 = true;
				console.log(gate2);
			}else{
				alert("다른 아이디를 입력해주세요");
				console.log(gate2);
			}
			
		}
		xhr.open("POST","NickCheckServlet");
		xhr.setRequestHeader("Content-Type","application/x-www-form-urlencoded");
		xhr.send(data2);
	}
	
</script>


</body>
</html>