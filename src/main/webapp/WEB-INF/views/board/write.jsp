<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<jsp:include page="/WEB-INF/views/common/top.jsp"/>

<div class="container">
    <div class="card">

        <form action="${pageContext.request.contextPath}/board/write"
              method="post"
              class="form-wrapper">

            <div class="form-row">
                <label for="title">제목 *</label>
                <input type="text" id="title" name="title" required/>
            </div>

            <div class="form-row">
                <label for="writer">작성자 *</label>
                <input type="text" id="writer" name="writer" required/>
            </div>

            <div class="form-row">
                <label for="content">내용</label>
                <textarea id="content" name="content" rows="10"></textarea>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">저장</button>
                <a href="${pageContext.request.contextPath}/board/list"
                   class="btn btn-outline">목록</a>
            </div>
        </form>

    </div>
</div>

<jsp:include page="/WEB-INF/views/common/bottom.jsp"/>
