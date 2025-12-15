// 等待DOM加载完成
document.addEventListener('DOMContentLoaded', function() {
    // 移动端导航菜单
    const hamburger = document.querySelector('.hamburger');
    const navMenu = document.querySelector('.nav-menu');

    if (hamburger) {
        hamburger.addEventListener('click', function() {
            hamburger.classList.toggle('active');
            navMenu.classList.toggle('active');
        });
    }

    // 点击导航链接时关闭移动端菜单
    document.querySelectorAll('.nav-menu a').forEach(link => {
        link.addEventListener('click', function() {
            hamburger.classList.remove('active');
            navMenu.classList.remove('active');
        });
    });

    // 表单验证
    const forms = document.querySelectorAll('form');
    forms.forEach(form => {
        form.addEventListener('submit', function(e) {
            const requiredFields = form.querySelectorAll('[required]');
            let isValid = true;

            requiredFields.forEach(field => {
                if (!field.value.trim()) {
                    isValid = false;
                    field.style.borderColor = '#dc3545';

                    // 显示错误提示
                    let errorMsg = field.parentNode.querySelector('.error-msg');
                    if (!errorMsg) {
                        errorMsg = document.createElement('span');
                        errorMsg.className = 'error-msg';
                        errorMsg.style.color = '#dc3545';
                        errorMsg.style.fontSize = '14px';
                        errorMsg.style.marginTop = '5px';
                        errorMsg.style.display = 'block';
                        field.parentNode.appendChild(errorMsg);
                    }
                    errorMsg.textContent = '此字段为必填项';
                } else {
                    field.style.borderColor = '#ddd';
                    const errorMsg = field.parentNode.querySelector('.error-msg');
                    if (errorMsg) {
                        errorMsg.remove();
                    }
                }
            });

            if (!isValid) {
                e.preventDefault();
                // 滚动到第一个错误字段
                const firstError = form.querySelector('[required][style*="border-color: rgb(220, 53, 69)"]');
                if (firstError) {
                    firstError.scrollIntoView({ behavior: 'smooth', block: 'center' });
                    firstError.focus();
                }
            }
        });
    });

    // 图片懒加载
    const images = document.querySelectorAll('img[data-src]');
    const imageObserver = new IntersectionObserver((entries, observer) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                const img = entry.target;
                img.src = img.dataset.src;
                img.removeAttribute('data-src');
                imageObserver.unobserve(img);
            }
        });
    });

    images.forEach(img => imageObserver.observe(img));

    // 滚动到顶部按钮
    const scrollToTopBtn = document.createElement('button');
    scrollToTopBtn.innerHTML = '<i class="fas fa-arrow-up"></i>';
    scrollToTopBtn.className = 'scroll-to-top';
    scrollToTopBtn.style.cssText = `
        position: fixed;
        bottom: 20px;
        right: 20px;
        width: 40px;
        height: 40px;
        background-color: #ff6b6b;
        color: white;
        border: none;
        border-radius: 50%;
        cursor: pointer;
        display: none;
        align-items: center;
        justify-content: center;
        z-index: 999;
        transition: all 0.3s;
    `;
    document.body.appendChild(scrollToTopBtn);

    window.addEventListener('scroll', function() {
        if (window.pageYOffset > 300) {
            scrollToTopBtn.style.display = 'flex';
        } else {
            scrollToTopBtn.style.display = 'none';
        }
    });

    scrollToTopBtn.addEventListener('click', function() {
        window.scrollTo({
            top: 0,
            behavior: 'smooth'
        });
    });

    // 搜索框自动完成功能（示例）
    const searchInput = document.querySelector('input[name="keyword"]');
    if (searchInput) {
        let searchTimeout;

        searchInput.addEventListener('input', function() {
            clearTimeout(searchTimeout);
            const keyword = this.value.trim();

            if (keyword.length > 0) {
                searchTimeout = setTimeout(() => {
                    // 这里可以发送AJAX请求获取搜索建议
                    console.log('搜索建议：', keyword);
                }, 300);
            }
        });
    }

    // 点赞功能
    const likeButtons = document.querySelectorAll('.btn-like');
    likeButtons.forEach(button => {
        button.addEventListener('click', function(e) {
            e.preventDefault();
            const recipeId = this.getAttribute('href').split('/').pop();

            // 发送AJAX请求
            fetch(`${window.location.origin}/recipe/like/${recipeId}`, {
                method: 'GET',
                headers: {
                    'X-Requested-With': 'XMLHttpRequest'
                }
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    const likeCount = this.querySelector('i').nextSibling;
                    likeCount.textContent = ` (${data.likeCount})`;
                    this.classList.add('liked');
                }
            })
            .catch(error => {
                console.error('点赞失败：', error);
                // 如果AJAX失败，则跳转到链接
                window.location.href = this.getAttribute('href');
            });
        });
    });

    // 菜谱图片上传预览（示例）
    const imageInput = document.querySelector('input[type="file"][accept*="image"]');
    if (imageInput) {
        imageInput.addEventListener('change', function(e) {
            const file = e.target.files[0];
            if (file && file.type.startsWith('image/')) {
                const reader = new FileReader();
                reader.onload = function(e) {
                    const preview = document.createElement('img');
                    preview.src = e.target.result;
                    preview.style.cssText = `
                        max-width: 200px;
                        max-height: 200px;
                        margin-top: 10px;
                        border-radius: 5px;
                    `;

                    // 移除旧预览
                    const oldPreview = imageInput.parentNode.querySelector('img');
                    if (oldPreview) {
                        oldPreview.remove();
                    }

                    imageInput.parentNode.appendChild(preview);
                };
                reader.readAsDataURL(file);
            }
        });
    }

    // 添加加载动画
    const loadingSpinner = document.createElement('div');
    loadingSpinner.innerHTML = '<div class="spinner"></div>';
    loadingSpinner.className = 'loading-overlay';
    loadingSpinner.style.cssText = `
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background-color: rgba(255, 255, 255, 0.8);
        display: none;
        align-items: center;
        justify-content: center;
        z-index: 9999;
    `;

    const spinnerStyle = document.createElement('style');
    spinnerStyle.textContent = `
        .spinner {
            width: 50px;
            height: 50px;
            border: 5px solid #f3f3f3;
            border-top: 5px solid #ff6b6b;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
    `;
    document.head.appendChild(spinnerStyle);
    document.body.appendChild(loadingSpinner);

    // 显示加载动画
    function showLoading() {
        loadingSpinner.style.display = 'flex';
    }

    // 隐藏加载动画
    function hideLoading() {
        loadingSpinner.style.display = 'none';
    }

    // 在表单提交时显示加载动画
    document.querySelectorAll('form').forEach(form => {
        form.addEventListener('submit', function() {
            showLoading();
        });
    });

    // 页面加载完成后隐藏加载动画
    window.addEventListener('load', function() {
        hideLoading();
    });

    // 删除确认对话框
    document.querySelectorAll('.btn-danger').forEach(button => {
        if (button.textContent.includes('删除')) {
            button.addEventListener('click', function(e) {
                if (!confirm('确定要删除吗？此操作不可恢复。')) {
                    e.preventDefault();
                }
            });
        }
    });

    // 工具函数：防抖
    function debounce(func, wait) {
        let timeout;
        return function executedFunction(...args) {
            const later = () => {
                clearTimeout(timeout);
                func(...args);
            };
            clearTimeout(timeout);
            timeout = setTimeout(later, wait);
        };
    }

    // 工具函数：节流
    function throttle(func, limit) {
        let inThrottle;
        return function() {
            const args = arguments;
            const context = this;
            if (!inThrottle) {
                func.apply(context, args);
                inThrottle = true;
                setTimeout(() => inThrottle = false, limit);
            }
        };
    }

    // 优化滚动事件
    const scrollHandler = throttle(() => {
        // 处理滚动相关的操作
    }, 100);

    window.addEventListener('scroll', scrollHandler);

    // 初始化工具提示（如果使用了tooltip库）
    if (typeof tooltip !== 'undefined') {
        tooltip.init();
    }

    console.log('菜谱分享系统脚本加载完成！');
});