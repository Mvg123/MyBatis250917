
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Simple Board</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            margin: 40px;
            background-color: #f5f5f5;
        }
        h1 {
            color: #333;
            margin-bottom: 20px;
        }
        form {
            background: #fff;
            padding: 25px;
            margin-bottom: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
        }
        input[type="text"], textarea {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
        }
        button, a.btn {
            display: inline-block;
            background-color: #007bff;
            color: white;
            padding: 10px 16px;
            text-decoration: none;
            border: none;
            border-radius: 4px;
            font-size: 14px;
            cursor: pointer;
            transition: background 0.2s ease-in-out;
        }
        a.btn-danger {
            background-color: #dc3545;
        }
        a.btn:hover, button:hover {
            opacity: 0.9;
        }
        table {
            width: 100%;
            background: white;
            border-collapse: collapse;
            border-radius: 6px;
            overflow: hidden;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }
        th, td {
            padding: 14px;
            border-bottom: 1px solid #eee;
            text-align: left;
        }
        th {
            background: #f0f0f0;
        }
        td:last-child {
            white-space: nowrap;
        }
    </style>
</head>
<body>
<form method="post" action="/board/save">
    <input type="hidden" name="id" value="${form.id}">
    제목 <input type="text" name="title" value="${form.title}"></br>
    내용 <textarea name="content">${form.content}</textarea>
    <button type="submit">등록</button>
</form>
<table>
    <tr><th>번호</th><th>제목</th><th>내용</th><th>작성일</th><th>액션</th></tr>
    <c:forEach var="item" items="${list}">
        <tr>
            <td>${item.id}</td>
            <td>${item.title}</td>
            <td>${item.content}</td>
            <td>${item.createdAt}</td>
            <td>
                <a href="/board?editId=${item.id}">수정</a>
                <a href="/board/delete/${item.id}" onclick="return confirm('정말 삭제할까요?')">삭제</a>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>
