<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="/WEB-INF/views/common/top.jsp"/>

<div class="container">
    <div class="card">

        <form method="get"
              action="${pageContext.request.contextPath}/board/list"
              class="toolbar">
            <select class="select" name="type">
                <option value="title"
                        <c:if test="${type == 'title'}">selected</c:if>>제목</option>
                <option value="writer"
                        <c:if test="${type == 'writer'}">selected</c:if>>작성자</option>
            </select>

            <input type="text" class="input" name="keyword" placeholder="검색어 입력"
                   value="${keyword != null ? keyword : ''}"/>

            <button class="btn btn-primary" type="submit">Search</button>
            <a href="${pageContext.request.contextPath}/board/write"
               class="btn btn-outline">Add</a>
        </form>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th class="center">no</th>
                    <th>title</th>
                    <th class="center">writer</th>
                    <th class="center">hit</th>
                    <th class="center">created_date</th>
                    <th class="center">menu</th>
                </tr>
                </thead>

                <tbody>
                <c:if test="${empty posts}">
                    <tr>
                        <td colspan="6" class="center" style="padding:20px;">
                            검색 결과가 없습니다.
                        </td>
                    </tr>
                </c:if>

                <c:forEach var="p" items="${posts}">
                    <tr>
                        <td class="center">${p.seq}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/board/view?seq=${p.seq}">
                                    ${p.title}
                            </a>
                        </td>
                        <td class="center">${p.writer}</td>
                        <td class="center">${p.cnt}</td>
                        <td class="center">
                            <fmt:formatDate value="${p.regdate}" pattern="yyyy-MM-dd HH:mm"/>
                        </td>
                        <td class="center">
                            <a href="${pageContext.request.contextPath}/board/edit?seq=${p.seq}"
                               class="btn btn-sm btn-outline">Edit</a>
                            <a href="${pageContext.request.contextPath}/board/delete?seq=${p.seq}"
                               onclick="return confirm('삭제하시겠습니까?');"
                               class="btn btn-sm btn-danger">Delete</a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>

        <!-- 페이지네이션 필요하면 여기 -->

    </div> <!-- .card -->
</div> <!-- .container -->

<jsp:include page="/WEB-INF/views/common/bottom.jsp"/>
