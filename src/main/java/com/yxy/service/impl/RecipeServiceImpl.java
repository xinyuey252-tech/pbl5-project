package com.yxy.service.impl;

import com.yxy.dao.RecipeDao;
import com.yxy.po.Recipe;
import com.yxy.service.RecipeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class RecipeServiceImpl implements RecipeService {

    @Autowired
    private RecipeDao recipeDao;

    @Override
    public List<Recipe> findAllPublished() {
        return recipeDao.findAllPublished();
    }

    @Override
    public Recipe findById(Integer id) {
        return recipeDao.findById(id);
    }

    @Override
    public List<Recipe> findByUserId(Integer userId) {
        return recipeDao.findByUserId(userId);
    }

    @Override
    public List<Recipe> findByCategory(String category) {
        return recipeDao.findByCategory(category);
    }

    @Override
    public List<Recipe> searchRecipes(String keyword) {
        System.out.println("RecipeServiceImpl.searchRecipes 被调用，关键词: " + keyword);
        List<Recipe> result = recipeDao.search(keyword);
        System.out.println("RecipeServiceImpl.searchRecipes 返回结果数量: " + result.size());
        return result;
    }

    @Override
    public boolean addRecipe(Recipe recipe) {
        int result = recipeDao.add(recipe);
        return result > 0;
    }

    @Override
    public boolean updateRecipe(Recipe recipe) {
        int result = recipeDao.update(recipe);
        return result > 0;
    }

    @Override
    public boolean deleteRecipe(Integer id) {
        int result = recipeDao.deleteById(id);
        return result > 0;
    }

    @Override
    public void increaseViewCount(Integer id) {
        recipeDao.increaseViewCount(id);
    }

    @Override
    public void increaseLikeCount(Integer id) {
        recipeDao.increaseLikeCount(id);
    }

    @Override
    public List<Recipe> findByPage(int pageNum, int pageSize) {
        int offset = (pageNum - 1) * pageSize;
        return recipeDao.findByPage(offset, pageSize);
    }

    @Override
    public int getTotalCount() {
        return recipeDao.countTotal();
    }
}