<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>관리자 페이지</h1>

<table>
	<thead>
		<tr>
			<th> id</th>
			<th> nick</th>
		</tr>
	</thead>
	<tbody id="tbody"></tbody>
</table>


<script>
	const tbody = document.querySelector("#tbody");
	const xhr = new XMLHttpRequest();
	xhr.onload = function (){
		const list = JSON.parse(xhr.responseText);
		console.log(list);
		tbody.innerHTML="";
		for(let i=0; i<list.length ; i++){
			const tr = document.createElement("tr");
			const td1 = document.createElement("td");
			const td2 = document.createElement("td");
			tbody.appendChild(tr);
			tr.appendChild(td1);
			tr.appendChild(td2);
			td1.textContent = list[i].id;
			td2.textContent = list[i].nick;
			
			const td3 = document.createElement("td");
			const btn = document.createElement("button");
			btn.textContent = "삭제";
			tr.appendChild(td3);
			td3.appendChild(btn);
			
			btn.addEventListener("click", (evt) => {
				console.log(evt.target.closest("tr").children[0].textContent);
				const id = evt.target.closest("tr").children[0].textContent;
				console.log(evt.target.closest("tr").children[1].textContent);
				const nick = evt.target.closest("tr").children[1].textContent;
				
				location.href = "RegDelServlet?id="+id+"&nick="+nick;
			});
			
		}
		
	}
	xhr.open("POST", "RegisterServlet");
	xhr.send();
	

</script>

</body>
</html>