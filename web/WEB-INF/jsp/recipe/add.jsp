<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../common/header.jsp" %>

<div class="container">
    <div class="recipe-form-container">
        <h2>发布新菜谱</h2>
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/recipe/add" method="post" class="recipe-form">
            <div class="form-group">
                <label for="title">菜谱标题 *</label>
                <input type="text" id="title" name="title" required>
            </div>

            <div class="form-group">
                <label for="description">菜谱描述 *</label>
                <textarea id="description" name="description" rows="3" required></textarea>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="category">分类</label>
                    <select id="category" name="category">
                        <option value="">请选择</option>
                        <option value="川菜">川菜</option>
                        <option value="粤菜">粤菜</option>
                        <option value="湘菜">湘菜</option>
                        <option value="家常菜">家常菜</option>
                        <option value="西餐">西餐</option>
                        <option value="甜品">甜品</option>
                        <option value="烘焙">烘焙</option>
                        <option value="饮品">饮品</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="difficulty">难度</label>
                    <select id="difficulty" name="difficulty">
                        <option value="简单">简单</option>
                        <option value="中等">中等</option>
                        <option value="困难">困难</option>
                    </select>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="cookTime">烹饪时间（分钟）</label>
                    <input type="number" id="cookTime" name="cookTime" min="1">
                </div>

                <div class="form-group">
                    <label for="servings">份数</label>
                    <input type="number" id="servings" name="servings" min="1" value="1">
                </div>
            </div>

            <div class="form-group">
                <label for="ingredients">食材准备</label>
                <textarea id="ingredients" name="ingredients" rows="5" placeholder="请输入食材列表，例如：&#10;鸡肉 300g&#10;土豆 2个&#10;胡萝卜 1根&#10;洋葱 1个"></textarea>
            </div>

            <div class="form-group">
                <label for="steps">制作步骤</label>
                <textarea id="steps" name="steps" rows="10" placeholder="请输入制作步骤，例如：&#10;1. 将鸡肉切块，用料酒和生抽腌制15分钟&#10;2. 土豆和胡萝卜切块备用&#10;3. 热锅下油，爆香葱姜蒜&#10;4. 下入鸡块翻炒至变色&#10;5. 加入蔬菜继续翻炒"></textarea>
            </div>

            
            <div class="form-actions">
                <button type="submit" class="btn btn-primary">发布菜谱</button>
                <a href="${pageContext.request.contextPath}/recipe/list" class="btn btn-secondary">取消</a>
            </div>
        </form>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>