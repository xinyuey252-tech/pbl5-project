package com.yxy.controller;

import com.yxy.po.Recipe;
import com.yxy.po.User;
import com.yxy.service.RecipeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
public class IndexController {

    @Autowired
    private RecipeService recipeService;

    // 首页
    @GetMapping("/")
    public String index(HttpSession session, Model model) {
        // 获取最新的菜谱
        List<Recipe> recipes = recipeService.findByPage(1, 6);
        model.addAttribute("recipes", recipes);

        // 检查用户登录状态
        User user = (User) session.getAttribute("user");
        if (user != null) {
            model.addAttribute("user", user);
        }

        return "index";
    }

    // 关于页面
    @GetMapping("/about")
    public String about() {
        return "about";
    }
}