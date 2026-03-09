<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
<nav>
	<a href="login.jsp">로그인...</a>
	<a href="signUp.jsp">회원등록...</a>
</nav>
<nav>
	<a href="writer.jsp">개시글 작성</a><br>
	<a href="lookUp.jsp">개시글 조회(수정, 삭제)</a>
</nav>

<div>
	<table>
		<thead>
		<tr>
			<th>번호</td>
			<th>작성자</td>
			<th>제목</td>
			<th>(댓글수)</td>
			<th>작성일자</td>
		</tr>
		</thead>
	
		<tbody id="tbody"></tbody>
	</table>
</div>
<%
	session.setAttribute("nick","하이바라");
	session.setAttribute("id","hi");
	session.setAttribute("pw","bara");
%>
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