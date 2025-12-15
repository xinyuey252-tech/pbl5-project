<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../common/header.jsp" %>

<div class="container">
    <div class="page-header">
        <h1>我的菜谱</h1>
        <a href="${pageContext.request.contextPath}/recipe/add" class="btn btn-primary">
            <i class="fas fa-plus"></i> 发布新菜谱
        </a>
    </div>

    <div class="recipe-grid">
        <c:forEach items="${recipes}" var="recipe">
            <div class="recipe-card">
                <div class="recipe-image">
                    <img src="${pageContext.request.contextPath}${recipe.coverImage}" alt="${recipe.title}" onerror="this.src='${pageContext.request.contextPath}/images/default-recipe.jpg'">
                    <div class="recipe-actions-overlay">
                        <a href="${pageContext.request.contextPath}/recipe/edit/${recipe.id}" class="btn btn-sm btn-primary">编辑</a>
                        <a href="${pageContext.request.contextPath}/recipe/delete/${recipe.id}" class="btn btn-sm btn-danger" onclick="return confirm('确定要删除这个菜谱吗？')">删除</a>
                    </div>
                </div>
                <div class="recipe-content">
                    <h3><a href="${pageContext.request.contextPath}/recipe/detail/${recipe.id}">${recipe.title}</a></h3>
                    <p class="recipe-description">${recipe.description}</p>
                                    </div>
            </div>
        </c:forEach>

        <c:if test="${empty recipes}">
            <div class="empty-state">
                <i class="fas fa-utensils"></i>
                <h3>还没有发布任何菜谱</h3>
                <p>分享你的拿手好菜，让更多人品尝到美味</p>
                <a href="${pageContext.request.contextPath}/recipe/add" class="btn btn-primary">发布第一个菜谱</a>
            </div>
        </c:if>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>