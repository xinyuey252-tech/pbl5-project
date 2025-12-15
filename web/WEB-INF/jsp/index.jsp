<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="common/header.jsp" %>

<div class="hero">
    <div class="container">
        <h1>分享美食，传递幸福</h1>
        <p>发现美味，分享快乐</p>
        <a href="${pageContext.request.contextPath}/recipe/list" class="btn btn-primary">探索菜谱</a>
    </div>
</div>

<div class="container index-container">
    <section class="featured">
        <h2>最新菜谱</h2>
        <div class="recipe-grid">
            <c:forEach items="${recipes}" var="recipe">
                <div class="recipe-card">
                    <div class="recipe-image">
                        <img src="${pageContext.request.contextPath}${recipe.coverImage}" alt="${recipe.title}" onerror="this.src='${pageContext.request.contextPath}/images/default-recipe.jpg'">
                    </div>
                    <div class="recipe-content">
                        <h3><a href="${pageContext.request.contextPath}/recipe/detail/${recipe.id}">${recipe.title}</a></h3>
                        <p class="recipe-description">${recipe.description}</p>
                        <div class="recipe-meta">
                            <span><i class="fas fa-user"></i> ${recipe.authorName}</span>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </section>
</div>

<%@ include file="common/footer.jsp" %>