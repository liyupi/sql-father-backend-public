-- H2内存数据库初始数据

-- 插入默认管理员用户 (密码: 12345678, 加密后: b0dd3697a192885d7c055db46155b26a)
INSERT INTO user (id, userName, userAccount, userAvatar, gender, userRole, userPassword, createTime, updateTime, isDelete)
VALUES (1, '管理员', 'admin', NULL, 0, 'admin', 'b0dd3697a192885d7c055db46155b26a', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 0);

-- 插入普通用户 (密码: 12345678, 加密后: b0dd3697a192885d7c055db46155b26a)
INSERT INTO user (id, userName, userAccount, userAvatar, gender, userRole, userPassword, createTime, updateTime, isDelete)
VALUES (2, '普通用户', 'user', NULL, 0, 'user', 'b0dd3697a192885d7c055db46155b26a', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 0);
