-- H2内存数据库初始数据

-- 插入默认管理员用户 (密码: 123456, 加密后: 1442de8d3dfff7f35f2a5f7c108b02b6)
INSERT INTO user (id, userName, userAccount, userAvatar, gender, userRole, userPassword, createTime, updateTime, isDelete)
VALUES (1, '管理员', 'admin', NULL, 0, 'admin', '1442de8d3dfff7f35f2a5f7c108b02b6', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 0);

-- 插入普通用户 (密码: 123456, 加密后: 1442de8d3dfff7f35f2a5f7c108b02b6)
INSERT INTO user (id, userName, userAccount, userAvatar, gender, userRole, userPassword, createTime, updateTime, isDelete)
VALUES (2, '普通用户', 'user', NULL, 0, 'user', '1442de8d3dfff7f35f2a5f7c108b02b6', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 0);
