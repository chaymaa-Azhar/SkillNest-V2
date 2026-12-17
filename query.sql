select*from categories;
select*from courses;
select prix,formateur,titre from courses;
select*from courses where statut=publie and prix =0 and langue =fr and niveau= debutant;
select*from courses where prix  BETWEEN 100 and 300 and titre like 'javascript' and langue in('ar','fr');
select*FROM courses order by date_publication DESC ;
select*FROM courses order by note DESC limit 5;
select DISTINCT formateur from courses;
select*from courses where note is null;
-- j5
select count(*)from  courses where statut='publie'

