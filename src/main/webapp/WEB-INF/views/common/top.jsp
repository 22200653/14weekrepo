<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>자유게시판</title>
    <link rel="stylesheet" href="<c:url value='/cssFile/style.css'/>">
</head>
<body>
<header class="header">
    <div class="header-title">
        <a href="${pageContext.request.contextPath}/board/list">자유게시판</a>
    </div>
</header>
