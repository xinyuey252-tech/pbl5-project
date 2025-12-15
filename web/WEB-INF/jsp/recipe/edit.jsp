<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../common/header.jsp" %>

<div class="container">
    <div class="recipe-form-container">
        <h2>编辑菜谱</h2>
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/recipe/edit" method="post" class="recipe-form">
            <input type="hidden" name="id" value="${recipe.id}">

            <div class="form-group">
                <label for="title">菜谱标题 *</label>
                <input type="text" id="title" name="title" value="${recipe.title}" required>
            </div>

            <div class="form-group">
                <label for="description">菜谱描述 *</label>
                <textarea id="description" name="description" rows="3" required>${recipe.description}</textarea>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="category">分类</label>
                    <select id="category" name="category">
                        <option value="">请选择</option>
                        <option value="川菜" ${recipe.category == '川菜' ? 'selected' : ''}>川菜</option>
                        <option value="粤菜" ${recipe.category == '粤菜' ? 'selected' : ''}>粤菜</option>
                        <option value="湘菜" ${recipe.category == '湘菜' ? 'selected' : ''}>湘菜</option>
                        <option value="家常菜" ${recipe.category == '家常菜' ? 'selected' : ''}>家常菜</option>
                        <option value="西餐" ${recipe.category == '西餐' ? 'selected' : ''}>西餐</option>
                        <option value="甜品" ${recipe.category == '甜品' ? 'selected' : ''}>甜品</option>
                        <option value="烘焙" ${recipe.category == '烘焙' ? 'selected' : ''}>烘焙</option>
                        <option value="饮品" ${recipe.category == '饮品' ? 'selected' : ''}>饮品</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="difficulty">难度</label>
                    <select id="difficulty" name="difficulty">
                        <option value="简单" ${recipe.difficulty == '简单' ? 'selected' : ''}>简单</option>
                        <option value="中等" ${recipe.difficulty == '中等' ? 'selected' : ''}>中等</option>
                        <option value="困难" ${recipe.difficulty == '困难' ? 'selected' : ''}>困难</option>
                    </select>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="cookTime">烹饪时间（分钟）</label>
                    <input type="number" id="cookTime" name="cookTime" min="1" value="${recipe.cookTime}">
                </div>

                <div class="form-group">
                    <label for="servings">份数</label>
                    <input type="number" id="servings" name="servings" min="1" value="${recipe.servings}">
                </div>
            </div>

            <div class="form-group">
                <label for="ingredients">食材准备</label>
                <textarea id="ingredients" name="ingredients" rows="5" placeholder="请输入食材列表，每行一个">${recipe.ingredients}</textarea>
            </div>

            <div class="form-group">
                <label for="steps">制作步骤</label>
                <textarea id="steps" name="steps" rows="10" placeholder="请输入制作步骤，每行一个">${recipe.steps}</textarea>
            </div>

            
            <div class="form-actions">
                <button type="submit" class="btn btn-primary">保存修改</button>
                <a href="${pageContext.request.contextPath}/recipe/detail/${recipe.id}" class="btn btn-secondary">取消</a>
            </div>
        </form>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>