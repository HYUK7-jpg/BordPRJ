<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>개시글 조회, 수정</h1>
	<div>
		로그인 정보: ${sessionScope.div_nick }<br>
		로그인 정보: ${sessionScope.nick }
		
	</div>
	
<table>
	<thead>
		<tr>
			<th>bordno</th>
			<th>title</th>
			<th>dates</th>
		</tr>
	</thead>
	
	<tbody id="tbody"></tbody>
</table>
<div id="box"></div>
<script>
	const tbody = document.querySelector("#tbody");
	const xhr = new XMLHttpRequest();
	const id = "${sessionScope.id }";
	const nick = "${sessionScope.nick }";
	console.log(id+", "+nick);
	
	xhr.onload = function (){
		const list = JSON.parse(xhr.responseText);
		console.log(list);
		
		tbody.innerHTML=" ";
		for(let i=0; i<list.length ; i++){
			const tr = document.createElement("tr");
			const td1 = document.createElement("td");
			const td2 = document.createElement("td");
			const td3 = document.createElement("td");
			
			
			tbody.appendChild(tr);
			tr.appendChild(td1);
			tr.appendChild(td2);
			tr.appendChild(td3);
		
			td1.textContent = list[i].bordno;	
			td2.textContent = list[i].title;
			td3.textContent = list[i].dates;
			
			const td4 = document.createElement("td");
			const td5 = document.createElement("td");
			tr.appendChild(td4);
			tr.appendChild(td5);
			
			const btn1 = document.createElement("button");
			const btn2 = document.createElement("button");
			btn1.textContent = "수정";
			btn2.textContent = "삭제";
			td4.appendChild(btn1);
			td5.appendChild(btn2);
			
			btn1.addEventListener("click",(evt) => {
				const area = document.createElement("textarea");
				const box = document.querySelector("#box");
				box.innerHTML="";
				const b_no= evt.target.closest("tr").children[0].textContent
				console.log(b_no);
				
				for(let i=0; i<list.length ; i++){
					if (list[i].bordno == b_no ){
						const A = list[i].texts
						box.appendChild(area);
						area.textContent = A;
						break;
					}
				}
				
				const btn = document.createElement("button");
				btn.textContent = "업데이트"
				box.appendChild(btn);
				btn.addEventListener("click",(evt)=>{
					alert("본문 수정 사항 반영중 "+b_no+area.value);
					const A = area.value;
					location.href = "UpdateServlet?bordno="+b_no+"&texts="+A;
	
				});
			});
			btn2.addEventListener("click",(evt) => {
				const b_no = evt.target.closest("tr").children[0].textContent
				location.href = "DelServlet?bordno="+b_no;
			});
		}
	}
	xhr.open("GET","ReWriterServlet?id="+id+"&nick="+nick );
	xhr.send();
	
	
</script>


</body>
</html>