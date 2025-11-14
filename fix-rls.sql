-- 修复 Supabase 行级安全策略问题
-- 在 Supabase SQL 编辑器中执行以下语句

-- 1. 禁用 recommendations 表的行级安全策略（最简单的方法）
ALTER TABLE recommendations DISABLE ROW LEVEL SECURITY;

-- 或者，如果你想要保持RLS但添加策略：

-- 2. 删除现有的策略（如果有）
DROP POLICY IF EXISTS "允许任何人插入推荐评论" ON recommendations;
DROP POLICY IF EXISTS "允许任何人读取推荐评论" ON recommendations;

-- 3. 创建新的策略允许所有人操作
CREATE POLICY "允许任何人插入推荐评论" ON recommendations
FOR INSERT WITH CHECK (true);

CREATE POLICY "允许任何人读取推荐评论" ON recommendations
FOR SELECT USING (true);

CREATE POLICY "允许任何人更新推荐评论" ON recommendations
FOR UPDATE USING (true);

CREATE POLICY "允许任何人删除推荐评论" ON recommendations
FOR DELETE USING (true);

-- 4. 对 movies 和 genres 表也做同样的处理
ALTER TABLE movies DISABLE ROW LEVEL SECURITY;
ALTER TABLE genres DISABLE ROW LEVEL SECURITY;