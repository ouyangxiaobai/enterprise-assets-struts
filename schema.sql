CREATE TABLE `comployee`  (
  `comployee_no` varchar(30) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `comployee_name` varchar(25) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `sex` varchar(5) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `age` int(10) UNSIGNED NOT NULL,
  `dept` varchar(45) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `profession` varchar(20) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `address` varchar(60) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `phone` varchar(20) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `comployee_status` varchar(10) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  PRIMARY KEY (`comployee_no`) USING BTREE,
  INDEX `fk_comployee_dept`(`dept`) USING BTREE,
  CONSTRAINT `fk_comployee_dept` FOREIGN KEY (`dept`) REFERENCES `department` (`dept`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = gb2312 COLLATE = gb2312_chinese_ci ROW_FORMAT = Dynamic;

CREATE TABLE `department`  (
  `dept` varchar(45) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  PRIMARY KEY (`dept`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = gb2312 COLLATE = gb2312_chinese_ci ROW_FORMAT = Dynamic;

CREATE TABLE `user_info`  (
  `userName` varchar(30) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `pwd` varchar(100) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `comployee_no` varchar(30) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `competence` varchar(15) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  PRIMARY KEY (`userName`) USING BTREE,
  INDEX `fk_userinfo_comployee`(`comployee_no`) USING BTREE,
  CONSTRAINT `fk_userinfo_comployee` FOREIGN KEY (`comployee_no`) REFERENCES `comployee` (`comployee_no`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = gb2312 COLLATE = gb2312_chinese_ci ROW_FORMAT = Dynamic;

CREATE TABLE `zc_info`  (
  `zc_id` varchar(30) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `zc_no` varchar(30) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `zc_name` varchar(50) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `zc_price` float NOT NULL,
  `zc_factory` varchar(50) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `zc_produceTime` varchar(20) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL DEFAULT '2008-01-01',
  `zc_buyTime` varchar(20) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL DEFAULT '2008-01-01',
  `zc_buyer` varchar(15) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `zc_type` varchar(20) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `zc_status` varchar(15) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `zc_bzxx` varchar(255) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NULL DEFAULT NULL,
  PRIMARY KEY (`zc_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = gb2312 COLLATE = gb2312_chinese_ci ROW_FORMAT = Dynamic;

CREATE TABLE `zc_inout`  (
  `inout_no` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `zc_id` varchar(30) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `comployee_no` varchar(30) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `out_time` varchar(20) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `should_time` varchar(20) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `back_time` varchar(20) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NULL DEFAULT NULL,
  PRIMARY KEY (`inout_no`) USING BTREE,
  INDEX `fk_zcinfo_zcinout`(`zc_id`) USING BTREE,
  CONSTRAINT `FK_zc_inout_1` FOREIGN KEY (`zc_id`) REFERENCES `zc_info` (`zc_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = gb2312 COLLATE = gb2312_chinese_ci ROW_FORMAT = Dynamic;

CREATE TABLE `zc_wx`  (
  `repair_no` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `zc_id` varchar(30) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `send_time` varchar(30) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `sender` varchar(50) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `login_user` varchar(50) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NOT NULL,
  `reason` varchar(50) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NULL DEFAULT NULL,
  `wx_time` varchar(30) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NULL DEFAULT NULL,
  `wx_result` varchar(45) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NULL DEFAULT NULL,
  `cost` float NULL DEFAULT NULL,
  `wx_comment` varchar(45) CHARACTER SET gb2312 COLLATE gb2312_chinese_ci NULL DEFAULT NULL,
  PRIMARY KEY (`repair_no`) USING BTREE,
  INDEX `fk_zcinfo_zcwx`(`zc_id`) USING BTREE,
  CONSTRAINT `fk_zcinfo_zcwx` FOREIGN KEY (`zc_id`) REFERENCES `zc_info` (`zc_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 32 CHARACTER SET = gb2312 COLLATE = gb2312_chinese_ci ROW_FORMAT = Dynamic;