<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../common/header.jsp" %>

<div class="container">
    <div class="profile-container">
        <div class="profile-header">
            <div class="profile-avatar">
                <img src="${pageContext.request.contextPath}/images/default-avatar.jpg" alt="头像">
            </div>
            <div class="profile-info">
                <h1>${user.nickname}</h1>
                <p class="profile-username">@${user.username}</p>
                <p class="profile-bio">${user.bio}</p>
                <div class="profile-stats">
                    <div class="stat">
                        <span class="stat-number">0</span>
                        <span class="stat-label">菜谱</span>
                    </div>
                    <div class="stat">
                        <span class="stat-number">0</span>
                        <span class="stat-label">粉丝</span>
                    </div>
                    <div class="stat">
                        <span class="stat-number">0</span>
                        <span class="stat-label">关注</span>
                    </div>
                </div>
            </div>
            <div class="profile-actions">
                <a href="${pageContext.request.contextPath}/user/edit" class="btn btn-primary">编辑资料</a>
                <a href="${pageContext.request.contextPath}/recipe/my" class="btn btn-secondary">我的菜谱</a>
            </div>
        </div>

        <div class="profile-details">
            <div class="detail-section">
                <h3>基本信息</h3>
                <div class="info-grid">
                    <div class="info-item">
                        <label>用户名</label>
                        <span>${user.username}</span>
                    </div>
                    <div class="info-item">
                        <label>昵称</label>
                        <span>${user.nickname}</span>
                    </div>
                    <div class="info-item">
                        <label>邮箱</label>
                        <span>${user.email}</span>
                    </div>
                    <div class="info-item">
                        <label>手机号</label>
                        <span>${user.phone}</span>
                    </div>
                    <div class="info-item">
                        <label>性别</label>
                        <span>
                            <c:choose>
                                <c:when test="${user.gender == 1}">男</c:when>
                                <c:when test="${user.gender == 2}">女</c:when>
                                <c:otherwise>保密</c:otherwise>
                            </c:choose>
                        </span>
                    </div>
                    <div class="info-item">
                        <label>注册时间</label>
                        <span><fmt:formatDate value="${user.createTime}" pattern="yyyy-MM-dd"/></span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>