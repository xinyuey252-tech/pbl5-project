<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../common/header.jsp" %>

<div class="container">
    <div class="recipe-detail">
        <div class="recipe-header">
            <h1>${recipe.title}</h1>
            <div class="recipe-info">
                <span><i class="fas fa-user"></i> ${recipe.authorName}</span>
                <span><i class="fas fa-calendar"></i> <fmt:formatDate value="${recipe.createTime}" pattern="yyyy-MM-dd"/></span>
                <span><i class="fas fa-clock"></i> ${recipe.cookTime}分钟</span>
                <span><i class="fas fa-signal"></i> ${recipe.difficulty}</span>
                <span><i class="fas fa-users"></i> ${recipe.servings}人份</span>
            </div>
        </div>

        <div class="recipe-image">
            <img src="${pageContext.request.contextPath}${recipe.coverImage}" alt="${recipe.title}" onerror="this.src='${pageContext.request.contextPath}/images/default-recipe.jpg'">
        </div>

        <div class="recipe-description">
            <h2>菜谱介绍</h2>
            <p>${recipe.description}</p>
        </div>

        <div class="recipe-section">
            <h2>食材准备</h2>
            <div class="ingredients">
                <pre>${recipe.ingredients}</pre>
            </div>
        </div>

        <div class="recipe-section">
            <h2>制作步骤</h2>
            <div class="steps">
                <pre>${recipe.steps}</pre>
            </div>
        </div>

        
        
        <c:if test="${not empty sessionScope.user and sessionScope.user.id == recipe.userId}">
            <div class="recipe-owner-actions">
                <a href="${pageContext.request.contextPath}/recipe/edit/${recipe.id}" class="btn btn-primary">编辑</a>
                <a href="${pageContext.request.contextPath}/recipe/delete/${recipe.id}" class="btn btn-danger" onclick="return confirm('确定要删除这个菜谱吗？')">删除</a>
            </div>
        </c:if>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>