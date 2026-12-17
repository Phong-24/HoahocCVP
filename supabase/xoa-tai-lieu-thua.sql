-- Dọn 2 mục bán theo buổi trước khi gắn video mới
--   Bài giảng lý thuyết và bài tập ứng dụng = video Online 2025 (34 buổi)
--   Bài tập theo chương                     = video Online 2026
-- 1) Gỡ toàn bộ link video cũ (video trên Bunny đã mất)
-- 2) Xóa các buổi thừa của mục Bài giảng lý thuyết: Buổi 35 trở đi (không có video 2025)
-- Không hoàn tác được.

-- Xem trước những buổi sẽ bị xóa:
select id, tag, title from shop_docs
where category = 'Bài giảng lý thuyết và bài tập ứng dụng'
  and tag ~ '^Buổi [0-9]+$' and substring(tag from '[0-9]+')::int > 34
order by substring(tag from '[0-9]+')::int;

begin;
delete from file_secrets
where owner_type = 'shop_video'
  and owner_id in (select v.id from shop_videos v join shop_docs d on d.id = v.doc_id
                   where d.category in ('Bài giảng lý thuyết và bài tập ứng dụng', 'Bài tập theo chương'));
delete from shop_videos
where doc_id in (select id from shop_docs
                 where category in ('Bài giảng lý thuyết và bài tập ứng dụng', 'Bài tập theo chương'));

delete from file_secrets
where (owner_type = 'shop_doc' and owner_id in (select id from shop_docs
          where category = 'Bài giảng lý thuyết và bài tập ứng dụng'
            and tag ~ '^Buổi [0-9]+$' and substring(tag from '[0-9]+')::int > 34))
   or (owner_type = 'shop_file' and owner_id in (select f.id from shop_doc_files f join shop_docs d on d.id = f.doc_id
          where d.category = 'Bài giảng lý thuyết và bài tập ứng dụng'
            and d.tag ~ '^Buổi [0-9]+$' and substring(d.tag from '[0-9]+')::int > 34));
delete from shop_docs
where category = 'Bài giảng lý thuyết và bài tập ứng dụng'
  and tag ~ '^Buổi [0-9]+$' and substring(tag from '[0-9]+')::int > 34;
commit;

-- Kết quả: số buổi còn lại mỗi mục
select category, count(*) as so_buoi from shop_docs
where category in ('Bài giảng lý thuyết và bài tập ứng dụng', 'Bài tập theo chương') and tag ~ '^Buổi'
group by category;
