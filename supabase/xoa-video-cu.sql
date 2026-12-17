-- Gỡ các link video cũ (video trên Bunny đã bị xóa) khỏi 2 mục
-- "Bài giảng lý thuyết và bài tập ứng dụng" và "Bài tập theo chương".
-- Giữ nguyên tài liệu, file PDF, quyền đã mua. Không hoàn tác được.
begin;
delete from file_secrets
where owner_type = 'shop_video'
  and owner_id in (select v.id from shop_videos v join shop_docs d on d.id = v.doc_id
                   where d.category in ('Bài giảng lý thuyết và bài tập ứng dụng', 'Bài tập theo chương'));
delete from shop_videos
where doc_id in (select id from shop_docs
                 where category in ('Bài giảng lý thuyết và bài tập ứng dụng', 'Bài tập theo chương'));
commit;
select d.category, count(v.id) as so_video_con_lai
from shop_docs d left join shop_videos v on v.doc_id = d.id
where d.category in ('Bài giảng lý thuyết và bài tập ứng dụng', 'Bài tập theo chương')
group by d.category;
