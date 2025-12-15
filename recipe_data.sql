-- 四道菜谱的SQL插入数据
-- 数据库：javaee
-- 表名：recipes
-- 图片URL路径：将图片放在 web/images/ 目录下
-- 油焖大虾
INSERT INTO recipes (title, description, category, difficulty, cooking_time, ingredients, steps, image_url, user_id, status, view_count, like_count, create_time, update_time)
VALUES (
    '油焖大虾',
    '油焖大虾是一道经典的鲁菜，色泽红亮，口味鲜美，制作简单，是家常菜中的经典。',
    '家常菜',
    '简单',
    '20分钟',
    '["新鲜大虾 500g", "生姜 1块", "大葱 1根", "大蒜 3瓣", "料酒 2勺", "生抽 1勺", "老抽 1勺", "白糖 1勺", "盐 适量", "食用油 适量"]',
    '["1. 大虾洗净，剪去虾须和虾脚，从背部切开去虾线", "2. 生姜切片，大葱切段，大蒜切片备用", "3. 热锅下油，油温七成热时下大虾", "4. 大虾翻炒至变红，加入姜片、蒜片和葱段爆香", "5. 烹入料酒，加入生抽、老抽、白糖调色调味", "6. 加入少量清水焖煮2-3分钟", "7. 大火收汁，撒少许葱花即可出锅"]',
    '虾要选择新鲜的，开背去虾线可以让虾肉更加入味。油温一定要够高，这样炒出来的虾才会香。',
    '/images/recipe/youmenxia.jpg',
    1,
    1,
    1250,
    88,
    NOW(),
    NOW()
);

-- 糖醋排骨
INSERT INTO recipes (title, description, category, difficulty, cooking_time, ingredients, steps, tips, image_url, user_id, status, view_count, like_count, create_time, update_time)
VALUES (
    '糖醋排骨',
    '糖醋排骨是传统名菜，外酥里嫩，酸甜可口，色泽红润，老少皆宜。',
    '家常菜',
    '中等',
    '45分钟',
    '["猪小排 500g", "白糖 3勺", "醋 2勺", "生抽 1勺", "料酒 1勺", "盐 适量", "生姜 1块", "大蒜 3瓣", "葱花 适量", "白芝麻 适量", "食用油 适量"]',
    '["1. 排骨洗净切成小段，冷水下锅焯水去血沫", "2. 焯好水的排骨用料酒和生抽腌制15分钟", "3. 调制糖醋汁：白糖、醋、生抽、盐按3:2:1:0.5比例调制", "4. 热锅下油，油温六成热时下排骨炸至金黄", "5. 捞出控油，锅中留底油爆香姜蒜", "6. 倒入糖醋汁煮开，下排骨翻炒", "7. 大火收汁，撒葱花和白芝麻即可"]',
    '炸排骨时油温要控制在160-170度，这样外酥里嫩。糖醋汁的比例很重要，可以根据个人口味调整。',
    '/images/recipe/tancupaigu.jpg',
    1,
    1,
    890,
    92,
    NOW(),
    NOW()
);

-- 可乐鸡翅
INSERT INTO recipes (title, description, category, difficulty, cooking_time, ingredients, steps, tips, image_url, user_id, status, view_count, like_count, create_time, update_time)
VALUES (
    '可乐鸡翅',
    '可乐鸡翅是一道创新菜，用可乐做调料，成品色泽红亮，味道鲜美，深受年轻人喜爱。',
    '家常菜',
    '简单',
    '30分钟',
    '["鸡翅中 8-10个", "可乐 1罐", "生姜 1块", "大蒜 3瓣", "料酒 1勺", "生抽 1勺", "老抽 1勺", "盐 适量", "葱花 适量"]',
    '["1. 鸡翅洗净，两面各划两刀方便入味", "2. 冷水下锅，加料酒和姜片焯水去腥", "3. 焯好水的鸡翅用厨房纸吸干水分", "4. 平底锅刷油，下鸡翅煎至两面金黄", "5. 加入姜片蒜片爆香", "6. 倒入可乐没过鸡翅", "7. 加生抽、老抽调色，大火煮开后转小火焖15分钟", "8. 大火收汁至浓稠，撒葱花即可"]',
    '选择大小均匀的鸡翅中，煎的时候要有耐心，两面都要煎到金黄。可乐选择普通甜味的即可。',
    '/images/recipe/kelejiwei.jpg',
    1,
    1,
    1560,
    124,
    NOW(),
    NOW()
);

-- 白灼生菜
INSERT INTO recipes (title, description, category, difficulty, cooking_time, ingredients, steps, tips, image_url, user_id, status, view_count, like_count, create_time, update_time)
VALUES (
    '白灼生菜',
    '白灼生菜是粤菜中的经典做法，保持蔬菜的鲜嫩和营养，做法简单，清爽健康。',
    '粤菜',
    '简单',
    '5分钟',
    '["生菜 500g", "生抽 2勺", "蚝油 1勺", "香油 1勺", "白糖 半勺", "蒜 3瓣", "生姜 1小块", "食用油 1勺", "高汤或清水 适量"]',
    '["1. 生菜洗净，掰成片状", "2. 大蒜切末，生姜切末", "3. 准备蘸料：生抽、蚝油、香油、白糖调匀", "4. 锅中加水烧开，加少许盐和食用油", "5. 下生菜焯水30秒，不要煮太久", "6. 立即捞出装盘，淋上调好的蘸料", "7. 另起油锅，下蒜末姜末爆香", "8. 将热油浇在生菜上即可"]',
    '生菜焯水时间一定要短，保持脆嫩口感。水中加盐和油可以让生菜保持翠绿。蘸料可以根据个人口味调整。',
    '/images/recipe/baizhuoshengcai.jpg',
    1,
    1,
    680,
    45,
    NOW(),
    NOW()
);