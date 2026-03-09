<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>  
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<%


	
%>
<body>
<header>
	<h1>개시글 조회</h1>
</header>
<nav>
	<a href="#">로그인...</a>
	<a href="#">회원등록...</a>
</nav>
<div>
<c:forEach var="bord" items="${bord }" >
	<ul>
		<li>${bord.bordno }</li>
		<li>${bord.b_nick }</li>
		<li>${bord.title }</li>
		<li>${bord.dates }</li>
	</ul>
	<hr>
	<h3>본문</h3>
	<div>${bord.texts }</div>
	<hr>
</c:forEach>
</div>



<div>
<h3>댓글</h3>
<c:forEach var="bord" items="${bord }" >
	<form id="foorm">
		<input type="text" name="comm">
		<input type="hidden" name="bordno" value="${bord.bordno }">
		<input type="submit" value="댓글 등록">
	</form>
</c:forEach>

<div id="newComments">
	<c:forEach var="comm" items="${comm }">
		<ul>
			<li>${comm.comm }</li>
			<li>${comm.c_nick }</li>
		</ul>
	</c:forEach>
</div>

</div>

<script>
	const nCom= document.querySelector("#newComments");
	const foorm = document.querySelector("#foorm");
	const bordno = document.querySelector("input[name='bordno']");
	const comm = document.querySelector("input[name='comm']");
	
	foorm.addEventListener("submit",(e) => {
		e.preventDefault();
		
		const xhr = new XMLHttpRequest();
		const param = "bordno=" + bordno.value + "&comm=" + comm.value;
		
		xhr.onload = function (){
			const commlist = JSON.parse(xhr.responseText);
			console.log(commlist);
			
			comm.value="";
			nCom.innerHTML = "";
			for(let i=0; i<commlist.length ; i++){
				const ul = document.createElement("ul");
				const li1 = document.createElement("li");
				const li2 = document.createElement("li");
				
				nCom.appendChild(ul);
				ul.appendChild(li1);
				ul.appendChild(li2);
				
				li1.textContent = commlist[i].comm;
				li2.textContent = commlist[i].c_nick;
			}
			
			
		}
		xhr.open("POST","commentUploadServlet");
		xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
		xhr.send(param);
	});
	

	
</script>

</body>
</html>