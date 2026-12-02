declare @actid int=367
--delete from ans where ansid in(
--	select ansid
--	from ans
--	join q on ans_q=qid
--	where q_act=@actid
--)
--delete from q where q_act=@actid

declare @qid int

insert into q(q_act,qname,qdesc) values(@actid,'Allspice','https://www.spicejungle.com/allspice-berries')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Mexico','https://www.spicejungle.com/allspice-berries')

insert into q(q_act,qname,qdesc) values(@actid,'Anise','https://www.spicejungle.com/anise-seed')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Egypt','https://www.spicejungle.com/anise-seed')

insert into q(q_act,qname,qdesc) values(@actid,'Annatto','https://www.spicejungle.com/annatto-powder')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Peru','https://www.spicejungle.com/annatto-powder')

insert into q(q_act,qname,qdesc) values(@actid,'Basil','https://www.spicejungle.com/dried-basil')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Egypt','https://www.spicejungle.com/dried-basil')

insert into q(q_act,qname,qdesc) values(@actid,'Bay Leaves','https://www.spicejungle.com/ground-bay-leaves')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Türkiye','https://www.spicejungle.com/ground-bay-leaves')

insert into q(q_act,qname,qdesc) values(@actid,'Caraway','https://www.spicejungle.com/caraway-seed')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/caraway-seed')
,(@qid,'Türkiye','https://www.spicejungle.com/ground-caraway')

insert into q(q_act,qname,qdesc) values(@actid,'Cardamom','https://www.spicejungle.com/red-cardamom-cao-guo')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'China','https://www.spicejungle.com/red-cardamom-cao-guo')
,(@qid,'Guatemala','https://www.spicejungle.com/decorticated-cardamom')
,(@qid,'India','https://www.spicejungle.com/whole-black-cardamom')

insert into q(q_act,qname,qdesc) values(@actid,'Carom','https://www.spicejungle.com/ground-carom-seeds')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/ground-carom-seeds')

insert into q(q_act,qname,qdesc) values(@actid,'Celery','https://www.spicejungle.com/cross-cut-celery')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'China','https://www.spicejungle.com/cross-cut-celery')
,(@qid,'India','https://www.spicejungle.com/celery-seed')

insert into q(q_act,qname,qdesc) values(@actid,'Chervil','https://www.spicejungle.com/chervil')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Netherlands','https://www.spicejungle.com/chervil')

insert into q(q_act,qname,qdesc) values(@actid,'Chive','https://www.spicejungle.com/chive-powder')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'China','https://www.spicejungle.com/chive-powder')
,(@qid,'Germany','https://www.spicejungle.com/chive-flakes')

insert into q(q_act,qname,qdesc) values(@actid,'Cilantro','https://www.spicejungle.com/dried-cilantro')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Egypt','https://www.spicejungle.com/dried-cilantro')

insert into q(q_act,qname,qdesc) values(@actid,'Cinnamon','https://www.spicejungle.com/cinnamon-sticks-4-inch')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/cinnamon-sticks-4-inch')
,(@qid,'Indonesia','https://www.spicejungle.com/korintje-cinnamon-cassia-bark')
,(@qid,'Sri Lanka','https://www.spicejungle.com/ceylon-cinnamon-ground')
,(@qid,'Vietnam','https://www.spicejungle.com/ground-saigon-vietnamese-cinnamon')

insert into q(q_act,qname,qdesc) values(@actid,'Cloves','https://www.spicejungle.com/ground-cloves')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Brazil','https://www.spicejungle.com/ground-cloves')
,(@qid,'Indonesia','https://www.spicejungle.com/cloves-hand-picked')

insert into q(q_act,qname,qdesc) values(@actid,'Coriander','https://www.spicejungle.com/ground-coriander')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/ground-coriander')
,(@qid,'Morocco','https://www.spicejungle.com/coriander-seed-extra-bold')

insert into q(q_act,qname,qdesc) values(@actid,'Cumin','https://www.spicejungle.com/ground-cumin')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/ground-cumin')

insert into q(q_act,qname,qdesc) values(@actid,'Dill Pollen','https://www.spicejungle.com/dill-pollen')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'United States','https://www.spicejungle.com/dill-pollen')

insert into q(q_act,qname,qdesc) values(@actid,'Dill Seed','https://www.spicejungle.com/indian-dill-seed')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/indian-dill-seed')

insert into q(q_act,qname,qdesc) values(@actid,'Dill Weed','https://www.spicejungle.com/dill-weed')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Egypt','https://www.spicejungle.com/dill-weed')

insert into q(q_act,qname,qdesc) values(@actid,'Fennel','https://www.spicejungle.com/fennel-seeds')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/fennel-seeds')

insert into q(q_act,qname,qdesc) values(@actid,'Fennel Pollen','https://www.spicejungle.com/fennel-pollen')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'United States','https://www.spicejungle.com/fennel-pollen')

insert into q(q_act,qname,qdesc) values(@actid,'Fenugreek','https://www.spicejungle.com/fenugreek-leaves')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/fenugreek-leaves')

insert into q(q_act,qname,qdesc) values(@actid,'Galangal','https://www.spicejungle.com/galangal-whole')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/galangal-whole')

insert into q(q_act,qname,qdesc) values(@actid,'Garlic','https://www.spicejungle.com/garlic-powder')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'China','https://www.spicejungle.com/garlic-powder')

insert into q(q_act,qname,qdesc) values(@actid,'Ginger','https://www.spicejungle.com/cracked-ginger')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'China','https://www.spicejungle.com/cracked-ginger')
,(@qid,'India','https://www.spicejungle.com/ginger-powder')

insert into q(q_act,qname,qdesc) values(@actid,'Green Mango','https://www.spicejungle.com/amchoor-green-mango-powder')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/amchoor-green-mango-powder')

insert into q(q_act,qname,qdesc) values(@actid,'Hibiscus','https://www.spicejungle.com/hibiscus-flowers')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Egypt','https://www.spicejungle.com/hibiscus-flowers')

insert into q(q_act,qname,qdesc) values(@actid,'Horseradish','https://www.spicejungle.com/horseradish-powder')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'China','https://www.spicejungle.com/horseradish-powder')

insert into q(q_act,qname,qdesc) values(@actid,'Juniper Berries','https://www.spicejungle.com/juniper-berries')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Albania','https://www.spicejungle.com/juniper-berries')
,(@qid,'United States','https://www.spicejungle.com/ground-juniper-berries')

insert into q(q_act,qname,qdesc) values(@actid,'Lavender','https://www.spicejungle.com/culinary-dried-lavender')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'United States','https://www.spicejungle.com/culinary-dried-lavender')

insert into q(q_act,qname,qdesc) values(@actid,'Lemon Peel','https://www.spicejungle.com/granulated-lemon-peel')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Türkiye','https://www.spicejungle.com/granulated-lemon-peel')

insert into q(q_act,qname,qdesc) values(@actid,'Lemongrass','https://www.spicejungle.com/lemongrass-powder')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/lemongrass-powder')

insert into q(q_act,qname,qdesc) values(@actid,'Lime Peel','https://www.spicejungle.com/granulated-lime-peel')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Peru','https://www.spicejungle.com/granulated-lime-peel')

insert into q(q_act,qname,qdesc) values(@actid,'Mace','https://www.spicejungle.com/ground-mace')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/ground-mace')

insert into q(q_act,qname,qdesc) values(@actid,'Makrut Lime Leaves','https://www.spicejungle.com/kaffir-lime-leaves')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Thailand','https://www.spicejungle.com/kaffir-lime-leaves')

insert into q(q_act,qname,qdesc) values(@actid,'Marjoram','https://www.spicejungle.com/marjoram')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Egypt','https://www.spicejungle.com/marjoram')

insert into q(q_act,qname,qdesc) values(@actid,'Mustard','https://www.spicejungle.com/mustard-powder')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Canada','https://www.spicejungle.com/mustard-powder')
,(@qid,'India','https://www.spicejungle.com/black-mustard-seed')

insert into q(q_act,qname,qdesc) values(@actid,'Nigella','https://www.spicejungle.com/nigella-seeds')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/nigella-seeds')

insert into q(q_act,qname,qdesc) values(@actid,'Nutmeg','https://www.spicejungle.com/ground-nutmeg')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/ground-nutmeg')

insert into q(q_act,qname,qdesc) values(@actid,'Onion','https://www.spicejungle.com/minced-onion')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'China','https://www.spicejungle.com/minced-onion')
,(@qid,'India','https://www.spicejungle.com/onion-powder')

insert into q(q_act,qname,qdesc) values(@actid,'Orange Peel','https://www.spicejungle.com/granulated-orange-peel')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Türkiye','https://www.spicejungle.com/granulated-orange-peel')

insert into q(q_act,qname,qdesc) values(@actid,'Oregano','https://www.spicejungle.com/mexican-oregano')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Mexico','https://www.spicejungle.com/mexican-oregano')
,(@qid,'Türkiye','https://www.spicejungle.com/ground-oregano')

insert into q(q_act,qname,qdesc) values(@actid,'Parsley','https://www.spicejungle.com/parsley-flakes')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Hungary','https://www.spicejungle.com/parsley-flakes')

insert into q(q_act,qname,qdesc) values(@actid,'Poppy Seeds','https://www.spicejungle.com/poppy-seeds')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Australia','https://www.spicejungle.com/poppy-seeds')
,(@qid,'India','https://www.spicejungle.com/white-poppy-seeds')

insert into q(q_act,qname,qdesc) values(@actid,'Rosemary','https://www.spicejungle.com/ground-rosemary')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Morocco','https://www.spicejungle.com/ground-rosemary')
,(@qid,'Spain','https://www.spicejungle.com/dried-rosemary')

insert into q(q_act,qname,qdesc) values(@actid,'Saffron','https://www.spicejungle.com/greek-saffron')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Greece','https://www.spicejungle.com/greek-saffron')
,(@qid,'Iran','https://www.spicejungle.com/iranian-sargol-saffron')
,(@qid,'Spain','https://www.spicejungle.com/spanish-saffron')

insert into q(q_act,qname,qdesc) values(@actid,'Sage','https://www.spicejungle.com/dalmation-sage')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Albania','https://www.spicejungle.com/dalmation-sage')

insert into q(q_act,qname,qdesc) values(@actid,'Savory','https://www.spicejungle.com/ground-savory')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Albania','https://www.spicejungle.com/ground-savory')

insert into q(q_act,qname,qdesc) values(@actid,'Sesame Seeds','https://www.spicejungle.com/toasted-sesame-seeds')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/toasted-sesame-seeds')

insert into q(q_act,qname,qdesc) values(@actid,'Shallots','https://www.spicejungle.com/shallots')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'China','https://www.spicejungle.com/shallots')

insert into q(q_act,qname,qdesc) values(@actid,'Spearmint','https://www.spicejungle.com/spearmint')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Egypt','https://www.spicejungle.com/spearmint')

insert into q(q_act,qname,qdesc) values(@actid,'Star Anise','https://www.spicejungle.com/coarse-cut-star-anise')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/coarse-cut-star-anise')
,(@qid,'Vietnam','https://www.spicejungle.com/star-anise')

insert into q(q_act,qname,qdesc) values(@actid,'Sumac','https://www.spicejungle.com/ground-sumac')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Türkiye','https://www.spicejungle.com/ground-sumac')

insert into q(q_act,qname,qdesc) values(@actid,'Tamarind','https://www.spicejungle.com/tamarind-powder')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/tamarind-powder')

insert into q(q_act,qname,qdesc) values(@actid,'Tarragon','https://www.spicejungle.com/tarragon')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'France','https://www.spicejungle.com/tarragon')

insert into q(q_act,qname,qdesc) values(@actid,'Thyme','https://www.spicejungle.com/french-thyme-dried')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Morocco','https://www.spicejungle.com/french-thyme-dried')

insert into q(q_act,qname,qdesc) values(@actid,'Turmeric','https://www.spicejungle.com/turmeric-powder')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'India','https://www.spicejungle.com/turmeric-powder')

insert into q(q_act,qname,qdesc) values(@actid,'Vanilla Beans','https://www.spicejungle.com/ecuadorian-vanilla-beans')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Ecuador','https://www.spicejungle.com/ecuadorian-vanilla-beans')
,(@qid,'French Polynesia','https://www.spicejungle.com/tahitian-vanilla-beans')
,(@qid,'India','https://www.spicejungle.com/indian-vanilla-beans')
,(@qid,'Indonesia','https://www.spicejungle.com/tahitensis-vanilla-beans')
,(@qid,'Madagascar','https://www.spicejungle.com/vanilla-beans-madagascar-grade-b')
,(@qid,'Mexico','https://www.spicejungle.com/mexican-vanilla-beans')
,(@qid,'Papua New Guinea','https://www.spicejungle.com/png-tahitian-vanilla-beans')
,(@qid,'Samoa','https://www.spicejungle.com/samoan-vanilla-beans')
,(@qid,'Tanzania','https://www.spicejungle.com/ground-vanilla-tanzania')
,(@qid,'Tonga','https://www.spicejungle.com/tonga-vanilla-beans')
,(@qid,'Uganda','https://www.spicejungle.com/ugandan-vanilla-beans')

select * from q 
where q_act=@actid
