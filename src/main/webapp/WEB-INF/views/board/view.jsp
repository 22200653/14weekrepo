<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="/WEB-INF/views/common/top.jsp"/>

<div class="container">
    <div class="card">

        <div class="view-wrapper">
            <h2>${post.title}</h2>

            <div class="meta">
                <span>작성자: ${post.writer}</span>
                <span>조회수: ${post.cnt}</span>
                <span>작성일:
                    <fmt:formatDate value="${post.regdate}" pattern="yyyy-MM-dd HH:mm"/>
                </span>
            </div>

            <div class="content">
                <pre>${post.content}</pre>
            </div>

            <div class="form-actions">
                <a href="${pageContext.request.contextPath}/board/edit?seq=${post.seq}"
                   class="btn btn-outline">수정</a>
                <a href="${pageContext.request.contextPath}/board/delete?seq=${post.seq}"
                   onclick="return confirm('삭제하시겠습니까?');"
                   class="btn btn-danger">삭제</a>
                <a href="${pageContext.request.contextPath}/board/list" class="btn">목록</a>
            </div>
        </div>

    </div>
</div>

<jsp:include page="/WEB-INF/views/common/bottom.jsp"/>
