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

<div id="headNav">
	<c:if test="${sessionScope.nick == null }">
	<nav>
		<ul>
			<li><a href="login.jsp">로그인...</a></li>
			<li><a href="signUp.jsp">회원등록...</a></li>
		</ul>
	</nav>
	</c:if>
	
	<c:if test="${sessionScope.nick != null }">
	<nav>
		<form action="logOutServlet" method="POST">
			<input type="submit" value="로그아웃">
		</form>
	</nav>
	<nav>
		<ul>
			<li><a href="myStatus.jsp">내 정보 수정</a></li>
		</ul>
		<ul>
			<li><a href="writer.jsp">개시글 작성</a></li>
			<li><a href="reWrite.jsp">개시글 조회(수정, 삭제)</a></li>
		</ul>
	</nav>
	</c:if>
	
	<div>
		로그인 정보: ${sessionScope.div_nick }<br>
		로그인 정보: ${sessionScope.nick }
	</div>
</div>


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
				<li>${comm.c_no }</li>
				<li>${comm.comm }</li>
				<li>${comm.c_nick }</li>
				<li><button id="butt" onclick="del()">삭제</button></li>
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
				const li0 = document.createElement("li");
				const li1 = document.createElement("li");
				const li2 = document.createElement("li");
				const li3 = document.createElement("li");
				
				li0.textContent = commlist[i].c_no;
				li1.textContent = commlist[i].comm;
				li2.textContent = commlist[i].c_nick;
				const btn = document.createElement("button");
				btn.textContent = "삭제";
				li3.appendChild(btn);
				
				nCom.appendChild(ul);
				ul.appendChild(li0);
				ul.appendChild(li1);
				ul.appendChild(li2);
				ul.appendChild(li3);
				
				btn.addEventListener("click" , (evt) =>{
					del();
				});
				
			}
			
			
		}
		xhr.open("POST","commentUploadServlet");
		xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
		xhr.send(param);
	});
	
	function del(){
		console.log("댓글 삭제");
		console.log(event.target.closest("ul").children[0].textContent);
		const c_no = event.target.closest("ul").children[0].textContent
		
		const xhr = new XMLHttpRequest();
		xhr.onload = function (){
			
			const commlist = JSON.parse(xhr.responseText);
			console.log(commlist);
			
			comm.value="";
			nCom.innerHTML = "";
			for(let i=0; i<commlist.length ; i++){
				const ul = document.createElement("ul");
				const li0 = document.createElement("li");
				const li1 = document.createElement("li");
				const li2 = document.createElement("li");
				const li3 = document.createElement("li");
				
				li0.textContent = commlist[i].c_no;
				li1.textContent = commlist[i].comm;
				li2.textContent = commlist[i].c_nick;
				const btn = document.createElement("button");
				btn.textContent = "삭제";
				li3.appendChild(btn);
				
				nCom.appendChild(ul);
				ul.appendChild(li0);
				ul.appendChild(li1);
				ul.appendChild(li2);
				ul.appendChild(li3);
				
				btn.addEventListener("click" , (evt) =>{
					del();
				});
			}
		}
		xhr.open("GET","commDelServlet?c_no=" + c_no + "&bordno=" + bordno.value);
		xhr.send();
		
	}
	
	
	
</script>

</body>
</html>