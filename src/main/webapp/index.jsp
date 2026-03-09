<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
	tr{
		margin: 10px;
		border-bottom: 2px black solid;
	}
	td{
		margin: 10px;
		border-bottom: 1px black solid;
		border-right: 1px black solid;
	}

</style>
</head>

<body>
<header>
	<h1>개시판</h1>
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
	<c:if test="${sessionScope.nick == '자택관리인' }">
		<ul>
			<li><a href="adminPage.jsp">관리자 페이지</a></li>
		</ul>
	</c:if>
	
	<div>
		로그인 정보: ${sessionScope.div_nick }<br>
		로그인 정보: ${sessionScope.nick }<br>
		${sessionScope.id }
	</div>
</div>


<div>
	<table>
		<thead>
		<tr>
			<th>번호</th>
			<th>작성자</th>
			<th>제목</th>
			<th>(댓글수)</th>
			<th>작성일자</th>
		</tr>
		</thead>
	
		<tbody id="tbody"></tbody>
	</table>
</div>

<script>
	const tbody = document.querySelector("#tbody");
	
	function f(){
		const xml = new XMLHttpRequest();
		xml.onload = function (){
			const list = JSON.parse(xml.responseText);
			console.log(list);
			
			for(let i=0; i<list.length ; i++){
				const tr = document.createElement("tr");
				const td1 = document.createElement("td");
				const td2 = document.createElement("td");
				const td3 = document.createElement("td");
				const td4 = document.createElement("td");
				const td5 = document.createElement("td");
				
				tbody.innerHtml=" ";
				tbody.appendChild(tr);
				tr.appendChild(td1);
				tr.appendChild(td2);
				tr.appendChild(td3);
				tr.appendChild(td4);
				tr.appendChild(td5);
				
				td1.textContent = list[i].bordno;
				td2.textContent = list[i].b_nick;
				td3.textContent = list[i].title;
				td4.textContent = list[i].count;
				td5.textContent = list[i].dates;
					
			}
			
		}
		xml.open("GET","viewTableServlet");
		xml.send();	
	}
	f()
	
	tbody.addEventListener('click', (evt) => {
		const b_no= evt.target.closest("tr").children[0].textContent
		console.log(b_no);
		location.href = 'boardServlet?bordno=' + b_no;
	});
	
	
	
</script>


</body>
</html>