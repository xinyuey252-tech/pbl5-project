package com.yxy.dao;

import com.yxy.po.Recipe;
import org.apache.ibatis.annotations.Param;
import java.util.List;

public interface RecipeDao {
    // 查询所有发布的菜谱
    List<Recipe> findAllPublished();

    // 根据ID查询菜谱
    Recipe findById(@Param("id") Integer id);

    // 根据用户ID查询菜谱
    List<Recipe> findByUserId(@Param("userId") Integer userId);

    // 根据分类查询菜谱
    List<Recipe> findByCategory(@Param("category") String category);

    // 搜索菜谱（标题或描述）
    List<Recipe> search(@Param("keyword") String keyword);

    // 添加菜谱
    int add(Recipe recipe);

    // 更新菜谱
    int update(Recipe recipe);

    // 删除菜谱
    int deleteById(@Param("id") Integer id);

    // 增加浏览次数
    int increaseViewCount(@Param("id") Integer id);

    // 增加点赞次数
    int increaseLikeCount(@Param("id") Integer id);

    // 分页查询菜谱
    List<Recipe> findByPage(@Param("offset") int offset, @Param("pageSize") int pageSize);

    // 统计菜谱总数
    int countTotal();
}