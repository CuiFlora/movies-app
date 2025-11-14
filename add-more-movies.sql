-- 添加更多电影类型和电影数据到 Supabase 数据库

-- 1. 首先为 genres 表添加 slug 字段的唯一约束（如果还没有）
DO $$ 
BEGIN 
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'genres_slug_key') THEN
        ALTER TABLE public.genres ADD CONSTRAINT genres_slug_key UNIQUE (slug);
    END IF;
END $$;

-- 2. 添加新的电影类型（使用 INSERT ... ON CONFLICT 避免重复）
INSERT INTO public.genres (name, slug) VALUES 
('悬疑', 'thriller'),
('恐怖', 'horror'),
('动画', 'animation'),
('历史', 'history'),
('奇幻', 'fantasy'),
('音乐', 'music'),
('犯罪', 'crime'),
('战争', 'war'),
('纪录片', 'documentary'),
('家庭', 'family')
ON CONFLICT (slug) DO NOTHING;

-- 2. 添加更多电影数据
-- 科幻类 (genre_id = 1)
INSERT INTO public.movies (title, description, release_year, poster_url, genre_id) VALUES
('阿凡达', '在未来世界，人类通过基因工程创造的纳美人身体与潘多拉星球的土著居民互动。', 2009, 'https://placehold.co/200x300/0f172a/ffffff?text=Avatar', 1),
('流浪地球', '面对太阳即将爆炸的危机，人类带着地球踏上寻找新家园的漫长旅程。', 2019, 'https://placehold.co/200x300/1e3a8a/ffffff?text=Wandering+Earth', 1),
('黑客帝国', '一名程序员发现自己生活在一个由人工智能控制的虚拟现实中。', 1999, 'https://placehold.co/200x300/18181b/ffffff?text=The+Matrix', 1),
('降临', '语言学家被军方招募，与外星生物进行沟通，却发现自己看到了未来。', 2016, 'https://placehold.co/200x300/374151/ffffff?text=Arrival', 1);

-- 喜剧类 (genre_id = 2)
INSERT INTO public.movies (title, description, release_year, poster_url, genre_id) VALUES
('疯狂动物城', '在一个动物都市里，一只兔子警官和一只狐狸骗子联手破案。', 2016, 'https://placehold.co/200x300/701a75/ffffff?text=Zootopia', 2),
('功夫熊猫', '一只笨拙的熊猫梦想成为武林高手，却意外被选中为龙战士。', 2008, 'https://placehold.co/200x300/7c2d12/ffffff?text=Kung+Fu+Panda', 2),
('人在囧途', '一对陌生的旅伴在回家的路上经历了一系列搞笑又感人的事件。', 2010, 'https://placehold.co/200x300/365314/ffffff?text=Lost+on+Journey', 2),
('功夫', '斧头帮与猪笼城寨的江湖恩怨，平凡小人物意外成为武林高手。', 2004, 'https://placehold.co/200x300/713f12/ffffff?text=Kung+Fu+Hustle', 2);

-- 动作类 (genre_id = 3)
INSERT INTO public.movies (title, description, release_year, poster_url, genre_id) VALUES
('战狼2', '前特种兵在非洲战乱地区营救同胞，展现中国军人的英勇。', 2017, 'https://placehold.co/200x300/991b1b/ffffff?text=Wolf+Warrior+2', 3),
('速度与激情7', '飙车家族面对新的威胁，为保护家人而战。', 2015, 'https://placehold.co/200x300/7f1d1d/ffffff?text=Fast+7', 3),
('湄公河行动', '中国缉毒警察在湄公河流域追捕毒贩的真实故事改编。', 2016, 'https://placehold.co/200x300/164e63/ffffff?text=Operation+Mekong', 3),
('蜘蛛侠：英雄归来', '年轻的蜘蛛侠在高中学业和超级英雄职责之间寻找平衡。', 2017, 'https://placehold.co/200x300/0c4a6e/ffffff?text=Spider-Man', 3);

-- 爱情类 (genre_id = 4)
INSERT INTO public.movies (title, description, release_year, poster_url, genre_id) VALUES
('泰坦尼克号', '一段跨越阶级的浪漫爱情故事，发生在即将沉没的豪华邮轮上。', 1997, 'https://placehold.co/200x300/701a75/ffffff?text=Titanic', 4),
('你的名字。', '两个陌生高中生通过梦境互换身体，展开跨越时空的奇妙缘分。', 2016, 'https://placehold.co/200x300/1e3a8a/ffffff?text=Your+Name', 4),
('北京遇上西雅图', '拜金女与落魄医生在美国西雅图相遇相爱的故事。', 2013, 'https://placehold.co/200x300/374151/ffffff?text=Finding+Mr+Right', 4),
('初恋这件小事', '普通女孩为了吸引暗恋学长的注意，努力改变自己的青春故事。', 2010, 'https://placehold.co/200x300/164e63/ffffff?text=First+Love', 4);

-- 悬疑类 (genre_id = 5)
INSERT INTO public.movies (title, description, release_year, poster_url, genre_id) VALUES
('看不见的客人', '企业家被指控谋杀，在律师的逼问下逐渐揭开真相。', 2016, 'https://placehold.co/200x300/18181b/ffffff?text=The+Invisible+Guest', 5),
('消失的她', '丈夫寻找失踪妻子的过程中，发现了一个惊人的秘密。', 2022, 'https://placehold.co/200x300/0f172a/ffffff?text=Lost+in+the+Stars', 5),
('禁闭岛', '美国法警前往精神病院调查失踪案，却发现更大的阴谋。', 2010, 'https://placehold.co/200x300/374151/ffffff?text=Shutter+Island', 5);

-- 动画类 (genre_id = 7)
INSERT INTO public.movies (title, description, release_year, poster_url, genre_id) VALUES
('哪吒之魔童降世', '被命运诅咒的哪吒，用自己的方式证明"我命由我不由天"。', 2019, 'https://placehold.co/200x300/7c2d12/ffffff?text=Ne+Zha', 7),
('千与千寻', '小女孩在神秘汤屋中寻找父母，经历成长与冒险。', 2001, 'https://placehold.co/200x300/365314/ffffff?text=Spirited+Away', 7),
('寻梦环游记', '热爱音乐的男孩在亡灵节意外进入亡灵世界，寻找家族秘密。', 2017, 'https://placehold.co/200x300/713f12/ffffff?text=Coco', 7);

-- 3. 为这些电影添加一些初始评论
INSERT INTO public.recommendations (movie_id, user_name, rating, review_text) VALUES
(4, '电影爱好者', 9, '视觉效果震撼，卡梅隆的又一力作！'),
(4, '科幻迷', 8, '3D效果很出色，故事情节也很吸引人。'),
(5, '动画达人', 10, '动物城的设定太有创意了，每个角色都很有个性。'),
(6, '动作片粉丝', 9, '吴京的动作戏一如既往的精彩，爱国情怀很感人。'),
(7, '浪漫主义者', 10, '经典中的经典，每次看都会被感动。'),
(8, '悬疑爱好者', 9, '反转再反转，完全猜不到结局！'),
(9, '国漫支持者', 10, '国产动画的巅峰之作，特效和剧情都很棒！'),
(5, '家庭观众', 8, '很适合全家一起观看，既有趣又有教育意义。'),
(6, '军事迷', 9, '真实事件改编，展现了中国军人的英勇无畏。'),
(7, '经典影迷', 10, '莱昂纳多和凯特的表演太棒了，音乐也很经典。');

-- 4. 查询确认数据插入成功
SELECT '新增电影类型：' || COUNT(*) || ' 个' FROM public.genres;
SELECT '新增电影：' || COUNT(*) || ' 部' FROM public.movies;
SELECT '新增评论：' || COUNT(*) || ' 条' FROM public.recommendations;