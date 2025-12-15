  <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
  <footer>
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h3>关于我们</h3>
                    <p>寻味而来，告别饭愁。因为有我们，每一餐都充满惊喜。不准饭愁！</p>
                </div>
                <div class="footer-section">
                    <h3>快速链接</h3>
                    <ul>
                        <li><a href="${pageContext.request.contextPath}/">首页</a></li>
                        <li><a href="${pageContext.request.contextPath}/recipe/list">菜谱大全</a></li>
                        <li><a href="${pageContext.request.contextPath}/about">关于我们</a></li>
                    </ul>
                </div>
                <div class="footer-section">
                    <h3>联系我们</h3>
                    <p><i class="fas fa-envelope"></i> contact@recipe.com</p>
                    <p><i class="fas fa-phone"></i> 123-456-7890</p>
                </div>
            </div>
            <div class="footer-bottom">
                <p>【搞定一餐，不准饭愁！】</p>
            </div>
        </div>
    </footer>

    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>