CREATE DATABASE mini_project_ss15;
USE mini_project_ss15;

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 2.2 Bảng Posts
CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    content TEXT NOT NULL,
    like_count INT DEFAULT 0,
    comment_count INT DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) 
);

-- 2.3 Bảng Comments
CREATE TABLE comments (
    comment_id INT PRIMARY KEY AUTO_INCREMENT,
    post_id INT NOT NULL,
    user_id INT NOT NULL,
    content TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES posts(post_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 2.4 Bảng Likes
CREATE TABLE likes (
    like_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    post_id INT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ,
    FOREIGN KEY (post_id) REFERENCES posts(post_id),
    UNIQUE KEY unique_user_post (user_id, post_id)
);

-- 2.5 Bảng Friends
CREATE TABLE friends (
    friendship_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    friend_id INT NOT NULL,
    status VARCHAR(20)	 DEFAULT 'pending',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (friend_id) REFERENCES users(user_id),
    CHECK (user_id != friend_id),
    CONSTRAINT ck_status CHECK (status IN ('pending', 'accepted')),
    user_id_lesser INT GENERATED ALWAYS AS (LEAST(user_id, friend_id)) VIRTUAL,
    user_id_greater INT GENERATED ALWAYS AS (GREATEST(user_id, friend_id)) VIRTUAL,
    UNIQUE KEY unique_friend_pair (user_id_lesser, user_id_greater)
); 


-- Chèn 20 Users
INSERT INTO users (username, password, email) VALUES
('alice_01', 'pass123', 'alice@example.com'),
('bob_02', 'pass123', 'bob@example.com'),
('charlie_03', 'pass123', 'charlie@example.com'),
('david_04', 'pass123', 'david@example.com'),
('eve_05', 'pass123', 'eve@example.com'),
('frank_06', 'pass123', 'frank@example.com'),
('grace_07', 'pass123', 'grace@example.com'),
('henry_08', 'pass123', 'henry@example.com'),
('ivy_09', 'pass123', 'ivy@example.com'),
('jack_10', 'pass123', 'jack@example.com'),
('kate_11', 'pass123', 'kate@example.com'),
('leo_12', 'pass123', 'leo@example.com'),
('mary_13', 'pass123', 'mary@example.com'),
('nathan_14', 'pass123', 'nathan@example.com'),
('olivia_15', 'pass123', 'olivia@example.com'),
('peter_16', 'pass123', 'peter@example.com'),
('quinn_17', 'pass123', 'quinn@example.com'),
('rachel_18', 'pass123', 'rachel@example.com'),
('steve_19', 'pass123', 'steve@example.com'),
('tina_20', 'pass123', 'tina@example.com');

-- Chèn 20 Posts
INSERT INTO posts (user_id, content) VALUES
(1, 'Chào mọi người! Hôm nay trời đẹp quá, ai đi chơi không?'),
(2, 'Vừa hoàn thành dự án lớn. Mệt quá nhưng vui!'),
(3, 'Tìm người yêu code Python ai có kinh nghiệm không?'),
(4, 'Chia sẻ album nhạc Acoustic hay nhất mà tôi từng nghe!'),
(5, 'Cuối tuần rồi, cả nhóm đi ăn tối nhé! Ai tham gia?'),
(6, 'Học SQL Database thật thú vị. Ai muốn trao đổi không?'),
(7, 'Thời tiết hôm nay ôn ơ, làm việc thật thoải mái!'),
(8, 'Mới tìm được quán cafe đẹp near trường, giới thiệu nè!'),
(9, 'Ai thích trà sữa không? Mình đang ở quán Trà Ngọc!'),
(10, 'Chuẩn bị thi cuối kỳ rồi, cố lên mọi người!'),
(11, 'Share tài liệu học tập cho ai cần nha!'),
(12, 'Tìm nhóm học tập môn Toán, ai tham gia không?'),
(13, 'Hôm nay sinh nhật bạn tui! Chúc mừng bạn tớ đi! 🎂'),
(14, 'Ai biết chỗ thuê laptop giá rẻ không?'),
(15, 'Mới xem phim hay quá, recommend cho mọi người!'),
(16, 'Tìm người đi gym cùng, ai quan tâm không?'),
(17, 'Ai thích du lịch không? Lần sau đi nhóm nhé!'),
(18, 'Chia sẻ món ăn ngon near đây, nè mọi người!'),
(19, 'Thi xong rồi, giờ relax thôi! Ai đi chơi?'),
(20, 'Cảm ơn mọi người đã ủng hộ, love you all! ❤️');

-- Chèn 20 Friends (20 mối quan hệ)
INSERT INTO friends (user_id, friend_id, status) VALUES
(1, 2, 'accepted'),
(1, 3, 'accepted'),
(1, 4, 'pending'),
(1, 5, 'accepted'),
(2, 3, 'accepted'),
(2, 4, 'accepted'),
(2, 5, 'pending'),
(3, 4, 'accepted'),
(3, 5, 'accepted'),
(3, 6, 'accepted'),
(4, 5, 'accepted'),
(4, 6, 'accepted'),
(4, 7, 'pending'),
(5, 6, 'accepted'),
(5, 7, 'accepted'),
(5, 8, 'accepted'),
(6, 7, 'accepted'),
(6, 8, 'accepted'),
(7, 8, 'pending'),
(7, 9, 'accepted');

-- Chèn 20 Likes
INSERT INTO likes (user_id, post_id) 
VALUES
(1, 2),
(3, 1),
(4, 1),
(5, 1),
(6, 2),
(7, 2),
(8, 3),
(9, 3),
(10, 4),
(11, 4),
(12, 5),
(13, 5),
(14, 6),
(15, 6),
(16, 7),
(17, 7),
(18, 8),
(19, 8),
(20, 9),
(1, 10);

-- Chèn 20 Comments
INSERT INTO comments (post_id, user_id, content) 
VALUES
(1, 2, 'Đi chứ, hôm nay mình rảnh!'),
(1, 3, 'Trời đẹp thật, cả nhóm đi đâu?'),
(2, 1, 'Chúc mừng bạn! Cố lên nhé!'),
(3, 5, 'Mình cũng muốn học Python, liên hệ nhé!'),
(4, 6, 'Album gì vậy, chia sẻ đi!'),
(5, 7, 'Mình tham gia! Đi đâu thế?'),
(6, 8, 'Hay quá, bạn học ở đâu vậy?'),
(7, 9, 'Thời tiết đẹp, làm việc hiệu quả!'),
(8, 10, 'Quán nào vậy, chỉ mình với!'),
(9, 11, 'Mình cũng thích trà sữa!'),
(10, 12, 'Cố lên! Chúc bạn thi tốt!'),
(11, 13, 'Cảm ơn bạn đã share!'),
(12, 14, 'Mình tham gia nè!'),
(13, 15, 'Chúc mừng sinh nhật! 🎂'),
(14, 16, 'Biết chỗ nào, chia sẻ đi!'),
(15, 17, 'Phim gì vậy, kể ra nghe!'),
(16, 18, 'Mình cũng muốn đi gym!'),
(17, 19, 'Du lịch đâu vậy, tính sau!'),
(18, 20, 'Ở đâu vậy, ơ thèm quá!'),
(19, 1, 'Đi đâu nào, rủ mình nữa!');


create fulltext index idx_fulltext_content
on posts(content);

-- Chức năng 1: Khung nhìn Hồ sơ
create view view_user_info as
select user_id, username, email, created_at
from users;

select * 
from view_user_info;

-- Chức năng 2: Đăng ký tài khoản
drop procedure sp_add_user;
delimiter //
create procedure sp_add_user(p_username varchar(50), p_password varchar(255), p_email varchar(100))
begin
		declare get_username varchar(255);
		declare get_email varchar(255);
        
		select username
		into get_username
		from users
		where username = p_username;
        
        select username
		into get_email
		from users
		where email = p_email;
		
		if get_username is not null then
			signal sqlstate '45000'
			set message_text = 'Lỗi: tài khoản đã tồn tại';
		elseif get_email is not null then
			signal sqlstate '45000'
			set message_text = 'Lỗi: email đã tồn tại';
		else 
			insert into users(username, password, email)
			value
			(p_username, p_password, p_email);
		end if;
end //
delimiter ;

call sp_add_user('alice_01', 'pass123', 'alice@example.comm');
call sp_add_user('alice_021', 'pass123', 'alice@example.com');
call sp_add_user('alice_021', 'pass123', 'alicedemo@example.com');

-- Chức năng 3: Tự động đếm tương tác
DROP TRIGGER IF EXISTS tg_after_like_insert;
DROP TRIGGER IF EXISTS tg_after_like_delete;
DROP TRIGGER IF EXISTS tg_after_comment_insert;
DROP TRIGGER IF EXISTS tg_after_comment_delete;

DELIMITER //

CREATE TRIGGER tg_after_like_insert
AFTER INSERT ON likes
FOR EACH ROW
BEGIN
    UPDATE posts
    SET like_count = like_count + 1
    WHERE post_id = NEW.post_id;
END //

CREATE TRIGGER tg_after_like_delete
AFTER DELETE ON likes
FOR EACH ROW
BEGIN
    UPDATE posts
    SET like_count =
        CASE
            WHEN like_count > 0 THEN like_count - 1
            ELSE 0
        END
    WHERE post_id = OLD.post_id;
END //

CREATE TRIGGER tg_after_comment_insert
AFTER INSERT ON comments
FOR EACH ROW
BEGIN
    UPDATE posts
    SET comment_count = comment_count + 1
    WHERE post_id = NEW.post_id;
END //

CREATE TRIGGER tg_after_comment_delete
AFTER DELETE ON comments
FOR EACH ROW
BEGIN
    UPDATE posts
    SET comment_count =
        CASE
            WHEN comment_count > 0 THEN comment_count - 1
            ELSE 0
        END
    WHERE post_id = OLD.post_id;
END //
DELIMITER ;

-- TEST LIKE 
-- Kiểm tra trước khi thêm like
SELECT post_id, like_count
FROM posts
WHERE post_id = 1;
-- Thêm like
INSERT INTO likes(user_id, post_id)
VALUES (2, 1);
-- Kiểm tra sau khi thêm like
SELECT post_id, like_count
FROM posts
WHERE post_id = 1;
-- Xóa like
DELETE FROM likes
WHERE user_id = 2
AND post_id = 1;
-- Kiểm tra sau khi xóa like
SELECT post_id, like_count
FROM posts
WHERE post_id = 1;

-- TEST COMMENT
-- Kiểm tra trước khi thêm comment
SELECT post_id, comment_count
FROM posts
WHERE post_id = 1;
-- Thêm comment
INSERT INTO comments(post_id, user_id, content)
VALUES (1, 4, 'Bài viết hay quá!');
-- Kiểm tra sau khi thêm comment
SELECT post_id, comment_count
FROM posts
WHERE post_id = 1;
-- Xóa comment
DELETE FROM comments
WHERE post_id = 1
AND user_id = 4
AND content = 'Bài viết hay quá!';
-- Kiểm tra sau khi xóa comment
SELECT post_id, comment_count
FROM posts
WHERE post_id = 1;

-- Chức năng 4: Thống kê hoạt động người dùng
DELIMITER //

CREATE PROCEDURE sp_user_activity_report()
BEGIN
    SELECT 
        u.user_id,
        u.username,
        
        -- Đếm số bài viết
        COUNT(DISTINCT p.post_id) AS total_posts,
        
        -- Đếm số lượt like trên các bài viết của user
        COUNT(DISTINCT l.like_id) AS total_likes,
        
        -- Đếm số comment trên các bài viết của user
        COUNT(DISTINCT c.comment_id) AS total_comments
        
    FROM users u
    
    -- LEFT JOIN để user chưa có hoạt động vẫn hiển thị
    LEFT JOIN posts p 
        ON u.user_id = p.user_id
        
    LEFT JOIN likes l 
        ON p.post_id = l.post_id
        
    LEFT JOIN comments c 
        ON p.post_id = c.post_id
        
    GROUP BY u.user_id, u.username
    
    ORDER BY u.user_id;
END //

DELIMITER ;

-- TEST
CALL sp_user_activity_report();

-- chức năng 5
DELIMITER //

CREATE PROCEDURE sp_delete_user(IN p_user_id INT)
BEGIN
    -- Khai báo biến kiểm tra sự tồn tại của user
    DECLARE v_user_exists INT;

    -- Định nghĩa Error Handler để tự động ROLLBACK nếu gặp lỗi hệ thống
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        -- Hủy bỏ mọi thay đổi nếu có lỗi xảy ra
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lỗi hệ thống: Quá trình xóa tài khoản thất bại và đã được khôi phục.';
    END;

    -- Bắt đầu Giao dịch (Transaction)
    START TRANSACTION;

    -- Kiếm tra xem user_id có tồn tại trong hệ thống không
    SELECT COUNT(*) INTO v_user_exists FROM users WHERE user_id = p_user_id;

    IF v_user_exists = 0 THEN
        -- Nếu không tìm thấy user, báo lỗi và kết thúc giao dịch
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lỗi: Không tìm thấy tài khoản người dùng cần xóa.';
    ELSE
        -- 1. Xóa dữ liệu trong bảng friends (Kiểm tra cả 2 vai trò: người kết bạn và được kết bạn)
        DELETE FROM friends WHERE user_id = p_user_id OR friend_id = p_user_id;

        -- 2. Xóa dữ liệu trong bảng likes
        -- Xóa các lượt like DO user này thực hiện
        -- Hoặc các lượt like TRÊN các bài viết thuộc về user này
        DELETE FROM likes WHERE user_id = p_user_id OR post_id IN (SELECT post_id FROM posts WHERE user_id = p_user_id);

        -- 3. Xóa dữ liệu trong bảng comments
        -- Xóa các comment DO user này viết
        -- Hoặc các comment TRÊN các bài viết thuộc về user này
        DELETE FROM comments WHERE user_id = p_user_id OR post_id IN (SELECT post_id FROM posts WHERE user_id = p_user_id);

        -- 4. Xóa dữ liệu trong bảng posts thuộc sở hữu của user này
        DELETE FROM posts WHERE user_id = p_user_id;

        -- 5. Cuối cùng, xóa tài khoản chính tại bảng cha users
        DELETE FROM users WHERE user_id = p_user_id;

        -- Nếu mọi thứ chạy mượt mà không lỗi, lưu vĩnh viễn thay đổi vào DB
        COMMIT;
        
        -- Thông báo thành công
        SELECT CONCAT('Thành công: Đã xóa hoàn toàn tài khoản ID ', p_user_id, ' cùng toàn bộ dữ liệu liên quan.') AS message;
    END IF;

END //

DELIMITER ;

call sp_delete_user(1);



-- chức năng 6:  Kiểm soát kết bạn 

DELIMITER //
CREATE TRIGGER tg_before_friend_insert
BEFORE INSERT ON friends
FOR EACH ROW
BEGIN
    
    IF NEW.user_id = NEW.friend_id THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lỗi: Không thể tự kết bạn với chính mình';
    END IF;
    
    IF EXISTS (
        SELECT 1
        FROM friends
        WHERE user_id = NEW.user_id
          AND friend_id = NEW.friend_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lỗi: Đã gửi lời mời trước đó';
    END IF;
    
    IF EXISTS (
        SELECT 1
        FROM friends
        WHERE user_id = NEW.friend_id
          AND friend_id = NEW.user_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lỗi: Đã có lời mời ngược chiều';
    END IF;

END //
DELIMITER ;

INSERT INTO friends(user_id, friend_id) VALUES (1,1);
INSERT INTO friends(user_id, friend_id) VALUES (1,4);
INSERT INTO friends(user_id, friend_id) VALUES (2,1);
