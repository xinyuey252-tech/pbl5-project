package com.yxy.service;

import com.yxy.po.Recipe;
import java.util.List;

public interface RecipeService {
    // 查询所有发布的菜谱
    List<Recipe> findAllPublished();

    // 根据ID查询菜谱
    Recipe findById(Integer id);

    // 根据用户ID查询菜谱
    List<Recipe> findByUserId(Integer userId);

    // 根据分类查询菜谱
    List<Recipe> findByCategory(String category);

    // 搜索菜谱
    List<Recipe> searchRecipes(String keyword);

    // 添加菜谱
    boolean addRecipe(Recipe recipe);

    // 更新菜谱
    boolean updateRecipe(Recipe recipe);

    // 删除菜谱
    boolean deleteRecipe(Integer id);

    // 增加浏览次数
    void increaseViewCount(Integer id);

    // 增加点赞次数
    void increaseLikeCount(Integer id);

    // 分页查询菜谱
    List<Recipe> findByPage(int pageNum, int pageSize);

    // 获取菜谱总数
    int getTotalCount();
}