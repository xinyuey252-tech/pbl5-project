package com.yxy.controller;

import com.yxy.po.Recipe;
import com.yxy.po.User;
import com.yxy.service.RecipeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/recipe")
public class RecipeController {

    @Autowired
    private RecipeService recipeService;

    // 显示菜谱列表
    @GetMapping("/list")
    public String list(@RequestParam(value = "page", defaultValue = "1") int page,
                      @RequestParam(value = "category", required = false) String category,
                      @RequestParam(value = "keyword", required = false) String keyword,
                      Model model) {

        // 强制输出所有参数
        System.out.println("=== RecipeController.list 被调用 ===");
        System.out.println("page: " + page);
        System.out.println("category: " + category);
        System.out.println("keyword: " + keyword);
        System.out.println("================================");
        int pageSize = 10;
        List<Recipe> recipes;
        int total;
        int totalPages;

        if (keyword != null && !keyword.trim().isEmpty()) {
            // 添加调试日志
            System.out.println("搜索关键词: " + keyword);
            System.out.println("关键词长度: " + keyword.length());
            System.out.println("关键词trim后: " + keyword.trim());

            recipes = recipeService.searchRecipes(keyword);
            System.out.println("搜索结果数量: " + recipes.size());

            total = recipes.size(); // 搜索结果总数
            totalPages = (int) Math.ceil((double) total / pageSize);
        } else if (category != null && !category.trim().isEmpty()) {
            recipes = recipeService.findByCategory(category);
            total = recipes.size(); // 分类结果总数
            totalPages = (int) Math.ceil((double) total / pageSize);
        } else {
            recipes = recipeService.findByPage(page, pageSize);
            total = recipeService.getTotalCount();
            totalPages = (int) Math.ceil((double) total / pageSize);
        }

        model.addAttribute("recipes", recipes);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("category", category);
        model.addAttribute("keyword", keyword);

        return "recipe/list";
    }

    // 显示菜谱详情
    @GetMapping("/detail/{id}")
    public String detail(@PathVariable("id") Integer id, Model model) {
        Recipe recipe = recipeService.findById(id);
        if (recipe == null) {
            return "redirect:/recipe/list";
        }

        
        model.addAttribute("recipe", recipe);
        return "recipe/detail";
    }

    // 显示添加菜谱页面
    @GetMapping("/add")
    public String showAddForm(HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }
        return "recipe/add";
    }

    // 处理添加菜谱请求
    @PostMapping("/add")
    public String add(@RequestParam("title") String title,
                     @RequestParam("description") String description,
                     @RequestParam(value = "category", required = false) String category,
                     @RequestParam(value = "difficulty", required = false) String difficulty,
                     @RequestParam(value = "cookTime", required = false) String cookTime,
                     @RequestParam(value = "servings", required = false) Integer servings,
                     @RequestParam(value = "ingredients", required = false) String ingredients,
                     @RequestParam(value = "steps", required = false) String steps,
                     HttpSession session,
                     Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }

        Recipe recipe = new Recipe();
        recipe.setTitle(title);
        recipe.setDescription(description);
        recipe.setCategory(category);
        recipe.setDifficulty(difficulty);
        recipe.setCookTime(cookTime);
        recipe.setServings(servings);

        // 处理ingredients和steps的JSON字段
        // 将普通文本转换为JSON数组格式
        if (ingredients != null && !ingredients.trim().isEmpty()) {
            // 将换行符分隔的食材转换为JSON数组
            String[] ingredientLines = ingredients.split("\n");
            StringBuilder jsonIngredients = new StringBuilder("[");
            for (int i = 0; i < ingredientLines.length; i++) {
                String line = ingredientLines[i].trim();
                if (!line.isEmpty()) {
                    if (jsonIngredients.length() > 1) {
                        jsonIngredients.append(",");
                    }
                    jsonIngredients.append("\"").append(line.replace("\"", "\\\"")).append("\"");
                }
            }
            jsonIngredients.append("]");
            recipe.setIngredients(jsonIngredients.toString());
        } else {
            recipe.setIngredients(null);
        }

        if (steps != null && !steps.trim().isEmpty()) {
            // 将换行符分隔的步骤转换为JSON数组
            String[] stepLines = steps.split("\n");
            StringBuilder jsonSteps = new StringBuilder("[");
            for (int i = 0; i < stepLines.length; i++) {
                String line = stepLines[i].trim();
                if (!line.isEmpty()) {
                    if (jsonSteps.length() > 1) {
                        jsonSteps.append(",");
                    }
                    jsonSteps.append("\"").append(line.replace("\"", "\\\"")).append("\"");
                }
            }
            jsonSteps.append("]");
            recipe.setSteps(jsonSteps.toString());
        } else {
            recipe.setSteps(null);
        }

        recipe.setUserId(user.getId());

        boolean success = recipeService.addRecipe(recipe);
        if (success) {
            return "redirect:/recipe/list";
        } else {
            model.addAttribute("error", "添加失败");
            return "recipe/add";
        }
    }

    // 显示编辑菜谱页面
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable("id") Integer id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }

        Recipe recipe = recipeService.findById(id);
        if (recipe == null || !recipe.getUserId().equals(user.getId())) {
            return "redirect:/recipe/list";
        }

        model.addAttribute("recipe", recipe);
        return "recipe/edit";
    }

    // 处理更新菜谱请求
    @PostMapping("/edit")
    public String edit(@RequestParam("id") Integer id,
                      @RequestParam("title") String title,
                      @RequestParam("description") String description,
                      @RequestParam(value = "category", required = false) String category,
                      @RequestParam(value = "difficulty", required = false) String difficulty,
                      @RequestParam(value = "cookTime", required = false) String cookTime,
                      @RequestParam(value = "servings", required = false) Integer servings,
                      @RequestParam(value = "ingredients", required = false) String ingredients,
                      @RequestParam(value = "steps", required = false) String steps,
                      HttpSession session,
                      Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }

        Recipe recipe = recipeService.findById(id);
        if (recipe == null || !recipe.getUserId().equals(user.getId())) {
            return "redirect:/recipe/list";
        }

        recipe.setTitle(title);
        recipe.setDescription(description);
        recipe.setCategory(category);
        recipe.setDifficulty(difficulty);
        recipe.setCookTime(cookTime);
        recipe.setServings(servings);

        // 处理ingredients和steps的JSON字段
        if (ingredients != null && !ingredients.trim().isEmpty()) {
            // 将换行符分隔的食材转换为JSON数组
            String[] ingredientLines = ingredients.split("\n");
            StringBuilder jsonIngredients = new StringBuilder("[");
            for (int i = 0; i < ingredientLines.length; i++) {
                String line = ingredientLines[i].trim();
                if (!line.isEmpty()) {
                    if (jsonIngredients.length() > 1) {
                        jsonIngredients.append(",");
                    }
                    jsonIngredients.append("\"").append(line.replace("\"", "\\\"")).append("\"");
                }
            }
            jsonIngredients.append("]");
            recipe.setIngredients(jsonIngredients.toString());
        } else {
            recipe.setIngredients(null);
        }

        if (steps != null && !steps.trim().isEmpty()) {
            // 将换行符分隔的步骤转换为JSON数组
            String[] stepLines = steps.split("\n");
            StringBuilder jsonSteps = new StringBuilder("[");
            for (int i = 0; i < stepLines.length; i++) {
                String line = stepLines[i].trim();
                if (!line.isEmpty()) {
                    if (jsonSteps.length() > 1) {
                        jsonSteps.append(",");
                    }
                    jsonSteps.append("\"").append(line.replace("\"", "\\\"")).append("\"");
                }
            }
            jsonSteps.append("]");
            recipe.setSteps(jsonSteps.toString());
        } else {
            recipe.setSteps(null);
        }

        boolean success = recipeService.updateRecipe(recipe);
        if (success) {
            return "redirect:/recipe/detail/" + id;
        } else {
            model.addAttribute("error", "更新失败");
            model.addAttribute("recipe", recipe);
            return "recipe/edit";
        }
    }

    // 删除菜谱
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable("id") Integer id, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }

        Recipe recipe = recipeService.findById(id);
        if (recipe != null && recipe.getUserId().equals(user.getId())) {
            recipeService.deleteRecipe(id);
        }

        return "redirect:/recipe/list";
    }

    
    // 显示我的菜谱
    @GetMapping("/my")
    public String myRecipes(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }

        List<Recipe> recipes = recipeService.findByUserId(user.getId());
        model.addAttribute("recipes", recipes);
        return "recipe/my";
    }
}