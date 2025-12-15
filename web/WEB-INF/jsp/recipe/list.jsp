<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ include file="../common/header.jsp" %>

<div class="container">
    <div class="page-header">
        <h1>菜谱大全</h1>
        <c:if test="${not empty sessionScope.user}">
            <a href="${pageContext.request.contextPath}/recipe/add" class="btn btn-primary">
                <i class="fas fa-plus"></i> 发布菜谱
            </a>
        </c:if>
    </div>

    <!-- 搜索结果提示 -->
    <c:if test="${not empty keyword}">
        <div class="search-result-info">
            <p><i class="fas fa-search"></i> 搜索 "${keyword}" 的结果：共找到 ${fn:length(recipes)} 个菜谱</p>
        </div>
    </c:if>

    <c:if test="${not empty category and empty keyword}">
        <div class="search-result-info">
            <p><i class="fas fa-filter"></i> 分类 "${category}" 的菜谱：共找到 ${fn:length(recipes)} 个</p>
        </div>
    </c:if>

    <div class="search-bar">
        <form action="${pageContext.request.contextPath}/recipe/list" method="get" class="search-form">
            <input type="text" name="keyword" value="${keyword}" placeholder="搜索菜谱...">
            <select name="category">
                <option value="">全部分类</option>
                <option value="川菜" ${category == '川菜' ? 'selected' : ''}>川菜</option>
                <option value="粤菜" ${category == '粤菜' ? 'selected' : ''}>粤菜</option>
                <option value="湘菜" ${category == '湘菜' ? 'selected' : ''}>湘菜</option>
                <option value="家常菜" ${category == '家常菜' ? 'selected' : ''}>家常菜</option>
                <option value="西餐" ${category == '西餐' ? 'selected' : ''}>西餐</option>
                <option value="甜品" ${category == '甜品' ? 'selected' : ''}>甜品</option>
            </select>
            <button type="submit" class="btn btn-secondary">搜索</button>
        </form>
    </div>

    <c:choose>
            <c:when test="${empty recipes}">
                <div class="empty-state">
                    <i class="fas fa-search"></i>
                    <h3>未找到相关菜谱</h3>
                    <c:choose>
                        <c:when test="${not empty keyword}">
                            <p>没有找到包含 "${keyword}" 的菜谱，请尝试其他关键词</p>
                        </c:when>
                        <c:otherwise>
                            <p>该分类下暂无菜谱</p>
                        </c:otherwise>
                    </c:choose>
                    <a href="${pageContext.request.contextPath}/recipe/list" class="btn btn-primary">查看所有菜谱</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="recipe-grid">
        <c:forEach items="${recipes}" var="recipe">
            <div class="recipe-card">
                <div class="recipe-image">
                    <img src="${pageContext.request.contextPath}${recipe.coverImage}" alt="${recipe.title}" onerror="this.src='${pageContext.request.contextPath}/images/default-recipe.jpg'">
                    <div class="recipe-category">${recipe.category}</div>
                </div>
                <div class="recipe-content">
                    <h3><a href="${pageContext.request.contextPath}/recipe/detail/${recipe.id}">${recipe.title}</a></h3>
                    <p class="recipe-description">${recipe.description}</p>
                    <div class="recipe-meta">
                        <span><i class="fas fa-user"></i> ${recipe.authorName}</span>
                        <span><i class="fas fa-clock"></i> ${recipe.cookTime}分钟</span>
                        <span><i class="fas fa-signal"></i> ${recipe.difficulty}</span>
                    </div>
                                    </div>
            </div>
        </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>

    <div class="pagination">
        <c:if test="${currentPage > 1}">
            <a href="${pageContext.request.contextPath}/recipe/list?page=${currentPage - 1}${category != null ? '&category=' + category : ''}${keyword != null ? '&keyword=' + keyword : ''}" class="btn">上一页</a>
        </c:if>

        <span class="page-info">第 ${currentPage} 页，共 ${totalPages} 页</span>

        <c:if test="${currentPage < totalPages}">
            <a href="${pageContext.request.contextPath}/recipe/list?page=${currentPage + 1}${category != null ? '&category=' + category : ''}${keyword != null ? '&keyword=' + keyword : ''}" class="btn">下一页</a>
        </c:if>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>