<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Basic Calculator</title>
<style>
body {
	background-color: #333;
	color: #ccc;
}

.container {
	width: 100%;
	height: 100%;
	display: flex;
	flex-direction: column;
	gap: 2rem;
	justify-content: center;
	align-items: center;
}

form {
	display: grid;
	gap: 3rem;
	padding: 2rem;
	border: 1px solid #aaa;
	border-radius: 1rem;
	width: 300px;
}

.input-fields {
	display: grid;
	gap: 2rem;
}

input {
	padding: 4px 8px;
	outline: none;
	font-size: 1.5rem;
	border-radius: 5px;
	border: none;
	border-bottom: 3px solid #aaa;
	background: transparent;
	color: #aaa;
}

.operation-btns {
	display: flex;
	flex-wrap: wrap;
	align-items: center;
	justify-content: space-evenly;
	gap: 1rem;
}

.operation-btns button {
	border-radius: 100px;
	border: 1px solid #aaa;
	outline: none;
	background: transparent;
	color: #fff;
	font-size: 1.5rem;
	width: 120px;
	height: 40px;
	cursor: pointer;
	text-align: center;
	line-height: 1;
}

.operation-btns button:hover {
	opacity: 0.7;
}

.output-fields {
	text-align: center;
	display: grid;
	gap: 1rem;
}

.output-fields h1 {
	color: green;
	font-size: 2rem;
}

.output-fields h3 {
	color: #aaa;
	font-size: 1.2rem;
}
</style>
</head>
<body>
	<div class="container">
		<h1>
			HI! <br> Have fun here!
		</h1>
		<form action="BasicServlet">
			<div class="input-fields">
				<input type="number" placeholder="Type first number here"
					name="num1"></input> <input type="number"
					placeholder="Type second number here" name="num2"></input>
			</div>
			<div class="operation-btns">
				<button name="btn" value="1">+</button>
				<button name="btn" value="2">-</button>
				<button name="btn" value="3">x</button>
				<button name="btn" value="4">/</button>
				<button name="btn" value="0">clear</button>
			</div>
		</form>
		<div class="output-fields">
			<h1>
				Answer:
				<%=request.getParameter("ans")%>
			</h1>
			<h3>
				Joke of the day: <br> 🤣
				<%=request.getParameter("joke")%>
				🤣
			</h3>
		</div>
	</div>
</body>
</html>