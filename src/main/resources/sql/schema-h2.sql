-- H2内存数据库初始化脚本

-- 用户表
CREATE TABLE IF NOT EXISTS user
(
    id           BIGINT AUTO_INCREMENT PRIMARY KEY,
    userName     VARCHAR(256)                           NULL,
    userAccount  VARCHAR(256)                           NOT NULL,
    userAvatar   VARCHAR(1024)                          NULL,
    gender       TINYINT                                NULL,
    userRole     VARCHAR(256) DEFAULT 'user'            NOT NULL,
    userPassword VARCHAR(512)                           NOT NULL,
    createTime   DATETIME     DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updateTime   DATETIME     DEFAULT CURRENT_TIMESTAMP NOT NULL,
    isDelete     TINYINT      DEFAULT 0                 NOT NULL,
    CONSTRAINT uni_userAccount UNIQUE (userAccount)
);

CREATE INDEX IF NOT EXISTS idx_userAccount ON user (userAccount);

-- 词库表
CREATE TABLE IF NOT EXISTS dict
(
    id            BIGINT AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(512)                       NULL,
    content       TEXT                               NULL,
    reviewStatus  INT      DEFAULT 0                 NOT NULL,
    reviewMessage VARCHAR(512)                       NULL,
    userId        BIGINT                             NOT NULL,
    createTime    DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updateTime    DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    isDelete      TINYINT  DEFAULT 0                 NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_dict_name ON dict (name);

-- 表信息表
CREATE TABLE IF NOT EXISTS table_info
(
    id            BIGINT AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(512)                       NULL,
    content       TEXT                               NULL,
    reviewStatus  INT      DEFAULT 0                 NOT NULL,
    reviewMessage VARCHAR(512)                       NULL,
    userId        BIGINT                             NOT NULL,
    createTime    DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updateTime    DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    isDelete      TINYINT  DEFAULT 0                 NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_table_info_name ON table_info (name);

-- 字段信息表
CREATE TABLE IF NOT EXISTS field_info
(
    id            BIGINT AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(512)                       NULL,
    fieldName     VARCHAR(512)                       NULL,
    content       TEXT                               NULL,
    reviewStatus  INT      DEFAULT 0                 NOT NULL,
    reviewMessage VARCHAR(512)                       NULL,
    userId        BIGINT                             NOT NULL,
    createTime    DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updateTime    DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    isDelete      TINYINT  DEFAULT 0                 NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_field_info_fieldName ON field_info (fieldName);
CREATE INDEX IF NOT EXISTS idx_field_info_name ON field_info (name);

-- 举报表
CREATE TABLE IF NOT EXISTS report
(
    id             BIGINT AUTO_INCREMENT PRIMARY KEY,
    content        TEXT                               NOT NULL,
    type           INT                                NOT NULL,
    reportedId     BIGINT                             NOT NULL,
    reportedUserId BIGINT                             NOT NULL,
    status         INT      DEFAULT 0                 NOT NULL,
    userId         BIGINT                             NOT NULL,
    createTime     DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updateTime     DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    isDelete       TINYINT  DEFAULT 0                 NOT NULL
);
