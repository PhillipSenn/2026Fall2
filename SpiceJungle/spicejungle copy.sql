declare @actid int=367
declare @qid int
-- Set @actid before running, e.g. declare @actid int=...

insert into q(q_act,qname) values(@actid,'Albania')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Juniper Berries' ,'https://www.spicejungle.com/juniper-berries')
,(@qid,'Sage' ,'https://www.spicejungle.com/dalmation-sage')
,(@qid,'Savory' ,'https://www.spicejungle.com/ground-savory')

insert into q(q_act,qname) values(@actid,'Australia')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Poppy Seeds' ,'https://www.spicejungle.com/poppy-seeds')

insert into q(q_act,qname) values(@actid,'Brazil')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Cloves' ,'https://www.spicejungle.com/ground-cloves')

insert into q(q_act,qname) values(@actid,'Canada')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Mustard' ,'https://www.spicejungle.com/mustard-powder')

insert into q(q_act,qname) values(@actid,'China')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Cardamom' ,'https://www.spicejungle.com/red-cardamom-cao-guo')
,(@qid,'Celery' ,'https://www.spicejungle.com/cross-cut-celery')
,(@qid,'Chive' ,'https://www.spicejungle.com/chive-powder')
,(@qid,'Garlic' ,'https://www.spicejungle.com/garlic-powder')
,(@qid,'Ginger' ,'https://www.spicejungle.com/cracked-ginger')
,(@qid,'Horseradish' ,'https://www.spicejungle.com/horseradish-powder')
,(@qid,'Onion' ,'https://www.spicejungle.com/minced-onion')
,(@qid,'Shallots' ,'https://www.spicejungle.com/shallots')

insert into q(q_act,qname) values(@actid,'Ecuador')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Vanilla Beans' ,'https://www.spicejungle.com/ecuadorian-vanilla-beans')

insert into q(q_act,qname) values(@actid,'Egypt')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Anise' ,'https://www.spicejungle.com/anise-seed')
,(@qid,'Basil' ,'https://www.spicejungle.com/dried-basil')
,(@qid,'Cilantro' ,'https://www.spicejungle.com/dried-cilantro')
,(@qid,'Dill Weed' ,'https://www.spicejungle.com/dill-weed')
,(@qid,'Hibiscus' ,'https://www.spicejungle.com/hibiscus-flowers')
,(@qid,'Marjoram' ,'https://www.spicejungle.com/marjoram')
,(@qid,'Spearmint' ,'https://www.spicejungle.com/spearmint')

insert into q(q_act,qname) values(@actid,'France')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Tarragon' ,'https://www.spicejungle.com/tarragon')

insert into q(q_act,qname) values(@actid,'French Polynesia')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Vanilla Beans' ,'https://www.spicejungle.com/tahitian-vanilla-beans')

insert into q(q_act,qname) values(@actid,'Germany')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Chive' ,'https://www.spicejungle.com/chive-flakes')

insert into q(q_act,qname) values(@actid,'Greece')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Saffron' ,'https://www.spicejungle.com/greek-saffron')

insert into q(q_act,qname) values(@actid,'Guatemala')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Cardamom' ,'https://www.spicejungle.com/decorticated-cardamom')

insert into q(q_act,qname) values(@actid,'Hungary')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Parsley' ,'https://www.spicejungle.com/parsley-flakes')

insert into q(q_act,qname) values(@actid,'India')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Caraway' ,'https://www.spicejungle.com/caraway-seed')
,(@qid,'Cardamom' ,'https://www.spicejungle.com/whole-black-cardamom')
,(@qid,'Carom' ,'https://www.spicejungle.com/ground-carom-seeds')
,(@qid,'Celery' ,'https://www.spicejungle.com/celery-seed')
,(@qid,'Cinnamon' ,'https://www.spicejungle.com/cinnamon-sticks-4-inch')
,(@qid,'Coriander' ,'https://www.spicejungle.com/ground-coriander')
,(@qid,'Cumin' ,'https://www.spicejungle.com/ground-cumin')
,(@qid,'Dill Seed' ,'https://www.spicejungle.com/indian-dill-seed')
,(@qid,'Fennel' ,'https://www.spicejungle.com/fennel-seeds')
,(@qid,'Fenugreek' ,'https://www.spicejungle.com/fenugreek-leaves')
,(@qid,'Galangal' ,'https://www.spicejungle.com/galangal-whole')
,(@qid,'Ginger' ,'https://www.spicejungle.com/ginger-powder')
,(@qid,'Green Mango' ,'https://www.spicejungle.com/amchoor-green-mango-powder')
,(@qid,'Lemongrass' ,'https://www.spicejungle.com/lemongrass-powder')
,(@qid,'Mace' ,'https://www.spicejungle.com/ground-mace')
,(@qid,'Mustard' ,'https://www.spicejungle.com/black-mustard-seed')
,(@qid,'Nigella' ,'https://www.spicejungle.com/nigella-seeds')
,(@qid,'Nutmeg' ,'https://www.spicejungle.com/ground-nutmeg')
,(@qid,'Onion' ,'https://www.spicejungle.com/onion-powder')
,(@qid,'Poppy Seeds' ,'https://www.spicejungle.com/white-poppy-seeds')
,(@qid,'Sesame Seeds' ,'https://www.spicejungle.com/toasted-sesame-seeds')
,(@qid,'Star Anise' ,'https://www.spicejungle.com/coarse-cut-star-anise')
,(@qid,'Tamarind' ,'https://www.spicejungle.com/tamarind-powder')
,(@qid,'Turmeric' ,'https://www.spicejungle.com/turmeric-powder')
,(@qid,'Vanilla Beans' ,'https://www.spicejungle.com/indian-vanilla-beans')

insert into q(q_act,qname) values(@actid,'Indonesia')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Cinnamon' ,'https://www.spicejungle.com/korintje-cinnamon-cassia-bark')
,(@qid,'Cloves' ,'https://www.spicejungle.com/cloves-hand-picked')
,(@qid,'Vanilla Beans' ,'https://www.spicejungle.com/tahitensis-vanilla-beans')

insert into q(q_act,qname) values(@actid,'Iran')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Saffron' ,'https://www.spicejungle.com/iranian-sargol-saffron')

insert into q(q_act,qname) values(@actid,'Madagascar')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Vanilla Beans' ,'https://www.spicejungle.com/vanilla-beans-madagascar-grade-b')

insert into q(q_act,qname) values(@actid,'Mexico')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Allspice' ,'https://www.spicejungle.com/allspice-berries')
,(@qid,'Oregano' ,'https://www.spicejungle.com/mexican-oregano')
,(@qid,'Vanilla Beans' ,'https://www.spicejungle.com/mexican-vanilla-beans')

insert into q(q_act,qname) values(@actid,'Morocco')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Coriander' ,'https://www.spicejungle.com/coriander-seed-extra-bold')
,(@qid,'Rosemary' ,'https://www.spicejungle.com/ground-rosemary')
,(@qid,'Thyme' ,'https://www.spicejungle.com/french-thyme-dried')

insert into q(q_act,qname) values(@actid,'Netherlands')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Chervil' ,'https://www.spicejungle.com/chervil')

insert into q(q_act,qname) values(@actid,'Papua New Guinea')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Vanilla Beans' ,'https://www.spicejungle.com/png-tahitian-vanilla-beans')

insert into q(q_act,qname) values(@actid,'Peru')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Annatto' ,'https://www.spicejungle.com/annatto-powder')
,(@qid,'Lime Peel' ,'https://www.spicejungle.com/granulated-lime-peel')

insert into q(q_act,qname) values(@actid,'Samoa')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Vanilla Beans' ,'https://www.spicejungle.com/samoan-vanilla-beans')

insert into q(q_act,qname) values(@actid,'Spain')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Rosemary' ,'https://www.spicejungle.com/dried-rosemary')
,(@qid,'Saffron' ,'https://www.spicejungle.com/spanish-saffron')

insert into q(q_act,qname) values(@actid,'Sri Lanka')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Cinnamon' ,'https://www.spicejungle.com/ceylon-cinnamon-ground')

insert into q(q_act,qname) values(@actid,'Tanzania')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Vanilla Beans' ,'https://www.spicejungle.com/ground-vanilla-tanzania')

insert into q(q_act,qname) values(@actid,'Thailand')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Makrut Lime Leaves' ,'https://www.spicejungle.com/kaffir-lime-leaves')

insert into q(q_act,qname) values(@actid,'Tonga')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Vanilla Beans' ,'https://www.spicejungle.com/tonga-vanilla-beans')

insert into q(q_act,qname) values(@actid,'Türkiye')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Bay Leaves' ,'https://www.spicejungle.com/ground-bay-leaves')
,(@qid,'Caraway' ,'https://www.spicejungle.com/ground-caraway')
,(@qid,'Lemon Peel' ,'https://www.spicejungle.com/granulated-lemon-peel')
,(@qid,'Orange Peel' ,'https://www.spicejungle.com/granulated-orange-peel')
,(@qid,'Oregano' ,'https://www.spicejungle.com/ground-oregano')
,(@qid,'Sumac' ,'https://www.spicejungle.com/ground-sumac')

insert into q(q_act,qname) values(@actid,'Uganda')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Vanilla Beans' ,'https://www.spicejungle.com/ugandan-vanilla-beans')

insert into q(q_act,qname) values(@actid,'United States')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Dill Pollen' ,'https://www.spicejungle.com/dill-pollen')
,(@qid,'Fennel Pollen' ,'https://www.spicejungle.com/fennel-pollen')
,(@qid,'Juniper Berries' ,'https://www.spicejungle.com/ground-juniper-berries')
,(@qid,'Lavender' ,'https://www.spicejungle.com/culinary-dried-lavender')

insert into q(q_act,qname) values(@actid,'Vietnam')
select @qid=scope_identity()
insert into ans(ans_q,ansname,ansdesc) values
 (@qid,'Cinnamon' ,'https://www.spicejungle.com/ground-saigon-vietnamese-cinnamon')
,(@qid,'Star Anise' ,'https://www.spicejungle.com/star-anise')
