<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>菜谱分享系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=${System.currentTimeMillis()}">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <header>
        <nav class="navbar">
            <div class="container">
                <a href="${pageContext.request.contextPath}/" class="logo">
                    <i class="fas fa-utensils"></i> 菜谱分享
                </a>
                <ul class="nav-menu">
                    <li><a href="${pageContext.request.contextPath}/"><i class="fas fa-home"></i> 首页</a></li>
                    <li><a href="${pageContext.request.contextPath}/recipe/list"><i class="fas fa-book"></i> 菜谱大全</a></li>
                    <c:choose>
                        <c:when test="${not empty sessionScope.user}">
                            <li class="dropdown">
                                <a href="#" class="dropdown-toggle">
                                    <i class="fas fa-user"></i> ${sessionScope.user.nickname}
                                </a>
                                <ul class="dropdown-menu">
                                    <li><a href="${pageContext.request.contextPath}/recipe/my">我的菜谱</a></li>
                                    <li><a href="${pageContext.request.contextPath}/recipe/add">发布菜谱</a></li>
                                    <li><a href="${pageContext.request.contextPath}/user/profile">个人中心</a></li>
                                    <li><a href="${pageContext.request.contextPath}/user/logout">退出登录</a></li>
                                </ul>
                            </li>
                        </c:when>
                        <c:otherwise>
                            <li><a href="${pageContext.request.contextPath}/user/login"><i class="fas fa-sign-in-alt"></i> 登录</a></li>
                            <li><a href="${pageContext.request.contextPath}/user/register"><i class="fas fa-user-plus"></i> 注册</a></li>
                        </c:otherwise>
                    </c:choose>
                </ul>
                <div class="hamburger">
                    <span></span>
                    <span></span>
                    <span></span>
                </div>
            </div>
        </nav>
    </header>