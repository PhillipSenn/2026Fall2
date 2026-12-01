-- PAGE 3 from the supplied Michelin Guide HTML.
-- 48 records in website order. Category references use individual cat.catid.
set xact_abort on
begin transaction
declare @price_grp int = 901
       ,@cuisine_grp int = 902

if not exists(select 1 from dbo.cat where cat_grp=@price_grp and catname=N'$$$')
    insert into dbo.cat(cat_grp,catname) values(@price_grp,N'$$$')
if not exists(select 1 from dbo.cat where cat_grp=@price_grp and catname=N'$$$$')
    insert into dbo.cat(cat_grp,catname) values(@price_grp,N'$$$$')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Cantonese')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Cantonese')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Chao Zhou')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Chao Zhou')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Classic French')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Classic French')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Creative')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Creative')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Creative French')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Creative French')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'European Contemporary')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'European Contemporary')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'French Contemporary')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'French Contemporary')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Indian')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Indian')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Innovative')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Innovative')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Italian')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Italian')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Italian Contemporary')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Italian Contemporary')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Japanese')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Japanese')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Mediterranean Cuisine')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Mediterranean Cuisine')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Modern British')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Modern British')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Modern Cuisine')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Modern Cuisine')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Modern French')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Modern French')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Southern Thai')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Southern Thai')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Sushi')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Sushi')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Taiwanese contemporary')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Taiwanese contemporary')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Taizhou')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Taizhou')

if object_id(N'dbo.restaurant',N'U') is null
begin
    create table dbo.restaurant
    (restaurantid int identity(1,1) primary key clustered
    ,restaurantname nvarchar(250) not null
    ,restauranthref nvarchar(450) not null
    ,stars int null
    ,restaurantlocation nvarchar(250) null
    ,price_cat int null
    ,price int null
    ,cuisine_cat int null
    )
end

declare @source table
(website_order int not null primary key, restaurantname nvarchar(250), restauranthref nvarchar(450), stars int, restaurantlocation nvarchar(250), price int, cuisine nvarchar(250))
insert into @source(website_order,restaurantname,restauranthref,stars,restaurantlocation,price,cuisine) values
    (1,N'La Table du Castellet',N'https://guide.michelin.com/us/en/provence-alpes-cote-dazur/le-castellet/restaurant/la-table-du-castellet',3,N'Le Castellet, France',4,N'Creative')
   ,(2,N'Plénitude - Cheval Blanc Paris',N'https://guide.michelin.com/us/en/ile-de-france/paris/restaurant/plenitude-cheval-blanc-paris',3,N'Paris, France',4,N'Creative')
   ,(3,N'Moor Hall',N'https://guide.michelin.com/us/en/lancashire/aughton/restaurant/moor-hall',3,N'Aughton, United Kingdom',4,N'Modern British')
   ,(4,N'DiverXO',N'https://guide.michelin.com/us/en/comunidad-de-madrid/madrid/restaurant/diverxo',3,N'Madrid, Spain',4,N'Creative')
   ,(5,N'La Pergola',N'https://guide.michelin.com/us/en/lazio/roma/restaurant/la-pergola69016',3,N'Rome, Italy',4,N'Mediterranean Cuisine')
   ,(6,N'Osteria Francescana',N'https://guide.michelin.com/us/en/emilia-romagna/modena/restaurant/osteria-francescana',3,N'Modena, Italy',4,N'Creative')
   ,(7,N'Enoteca Pinchiorri',N'https://guide.michelin.com/us/en/toscana/firenze/restaurant/enoteca-pinchiorri',3,N'Florence, Italy',4,N'Italian Contemporary')
   ,(8,N'Dal Pescatore Santini',N'https://guide.michelin.com/us/en/lombardia/runate/restaurant/dal-pescatore',3,N'Runate, Italy',4,N'Italian Contemporary')
   ,(9,N'Reale',N'https://guide.michelin.com/us/en/abruzzo/castel-di-sangro/restaurant/reale',3,N'Castel di Sangro, Italy',4,N'Modern Cuisine')
   ,(10,N'Piazza Duomo',N'https://guide.michelin.com/us/en/piemonte/alba/restaurant/piazza-duomo',3,N'Alba, Italy',4,N'Creative')
   ,(11,N'Sorn',N'https://guide.michelin.com/us/en/bangkok-region/bangkok/restaurant/sorn',3,N'Bangkok, Thailand',4,N'Southern Thai')
   ,(12,N'Sven Wassmer Memories',N'https://guide.michelin.com/us/en/sankt-gallen-region/bad-ragaz/restaurant/memories',3,N'Bad Ragaz, Switzerland',4,N'Creative')
   ,(13,N'Restaurant de l''Hôtel de Ville',N'https://guide.michelin.com/us/en/vaud/crissier/restaurant/restaurant-de-l-hotel-de-ville',3,N'Crissier, Switzerland',4,N'Classic French')
   ,(14,N'Chao Shang Chao (Chaoyang)',N'https://guide.michelin.com/us/en/beijing-municipality/beijing/restaurant/chao-shang-chao',3,N'Beijing, Chinese Mainland',4,N'Chao Zhou')
   ,(15,N'Xin Rong Ji (Xinyuan South Road)',N'https://guide.michelin.com/us/en/beijing-municipality/beijing/restaurant/xin-rong-ji-xinyuan-south-road',3,N'Beijing, Chinese Mainland',4,N'Taizhou')
   ,(16,N'Trèsind Studio',N'https://guide.michelin.com/us/en/dubai-emirate/dubai/restaurant/tresind-studio',3,N'Dubai',4,N'Indian')
   ,(17,N'FZN by Björn Frantzén',N'https://guide.michelin.com/us/en/dubai-emirate/dubai/restaurant/fzn-by-bjorn-frantzen',3,N'Dubai',4,N'Modern Cuisine')
   ,(18,N'Xin Rong Ji',N'https://guide.michelin.com/us/en/chengdu-municipality/chengdu/restaurant/xin-rong-ji-1207940',3,N'Chengdu, Chinese Mainland',3,N'Taizhou')
   ,(19,N'Zén',N'https://guide.michelin.com/us/en/singapore-region/singapore/restaurant/zen',3,N'Singapore',4,N'European Contemporary')
   ,(20,N'Taïrroir',N'https://guide.michelin.com/us/en/taipei-region/taipei/restaurant/tairroir',3,N'Taipei, Taiwan Region',4,N'Taiwanese contemporary')
   ,(21,N'L.A. Jordan',N'https://guide.michelin.com/us/en/rheinland-pfalz/deidesheim/restaurant/l-a-jordan',3,N'Deidesheim, Germany',4,N'Creative')
   ,(22,N'JAN',N'https://guide.michelin.com/us/en/bayern/mnchen/restaurant/jan-1204321',3,N'Munich, Germany',4,N'Creative')
   ,(23,N'The Table Kevin Fehling',N'https://guide.michelin.com/us/en/hamburg-region/hamburg/restaurant/the-table-kevin-fehling',3,N'Hamburg, Germany',4,N'Creative')
   ,(24,N'Waldhotel Sonnora',N'https://guide.michelin.com/us/en/rheinland-pfalz/dreis/restaurant/waldhotel-sonnora',3,N'Dreis, Germany',4,N'Classic French')
   ,(25,N'Tohru in der Schreiberei',N'https://guide.michelin.com/us/en/bayern/mnchen/restaurant/tohru-in-der-schreiberei',3,N'Munich, Germany',4,N'Modern Cuisine')
   ,(26,N'es:senz',N'https://guide.michelin.com/us/en/bayern/grassau/restaurant/es-senz',3,N'Grassau, Germany',4,N'Creative')
   ,(27,N'schanz. restaurant.',N'https://guide.michelin.com/us/en/rheinland-pfalz/piesport/restaurant/schanz-restaurant',3,N'Piesport, Germany',4,N'Modern French')
   ,(28,N'Hiša Franko',N'https://guide.michelin.com/us/en/gorizia/kobarid/restaurant/hisa-franko',3,N'Kobarid, Slovenia',4,N'Creative')
   ,(29,N'Frantzén',N'https://guide.michelin.com/us/en/stockholm-region/stockholm/restaurant/frantzen',3,N'Stockholm, Sweden',4,N'Creative')
   ,(30,N'Kadeau Copenhagen',N'https://guide.michelin.com/us/en/capital-region/copenhagen/restaurant/kadeau-copenhagen',3,N'Copenhagen, Denmark',4,N'Creative')
   ,(31,N'Jordnær',N'https://guide.michelin.com/us/en/capital-region/gentofte_1373269/restaurant/jordnaer',3,N'Gentofte, Denmark',4,N'Creative')
   ,(32,N'Maaemo',N'https://guide.michelin.com/us/en/oslo-region/oslo/restaurant/maaemo-1194933',3,N'Oslo, Norway',4,N'Creative')
   ,(33,N'Boury',N'https://guide.michelin.com/us/en/west-vlaanderen/roeselare/restaurant/boury',3,N'Roeselare, Belgium',4,N'Creative French')
   ,(34,N'Zilte',N'https://guide.michelin.com/us/en/antwerpen/be-antwerpen/restaurant/zilte',3,N'Antwerpen, Belgium',4,N'Creative')
   ,(35,N'Kikunoi Honten',N'https://guide.michelin.com/us/en/kyoto-region/kyoto/restaurant/kikunoi-honten',3,N'Kyoto, Japan',4,N'Japanese')
   ,(36,N'Miyamaso',N'https://guide.michelin.com/us/en/kyoto-region/kyoto/restaurant/miyamaso',3,N'Kyoto, Japan',3,N'Japanese')
   ,(37,N'Evvai',N'https://guide.michelin.com/us/en/sao-paulo-region/sao-paulo/restaurant/evvai',3,N'São Paulo, Brazil',4,N'Modern Cuisine')
   ,(38,N'Tuju',N'https://guide.michelin.com/us/en/sao-paulo-region/sao-paulo/restaurant/tuju',3,N'São Paulo, Brazil',4,N'Creative')
   ,(39,N'Taian Table',N'https://guide.michelin.com/us/en/shanghai-municipality/shanghai/restaurant/taian-table',3,N'Shanghai, Chinese Mainland',4,N'Innovative')
   ,(40,N'Jade Dragon',N'https://guide.michelin.com/us/en/macau-region/macau/restaurant/jade-dragon',3,N'Macau, Macau SAR',3,N'Cantonese')
   ,(41,N'8 1/2 Otto e Mezzo - Bombana',N'https://guide.michelin.com/us/en/hong-kong-region/hong-kong/restaurant/8%C2%BD-otto-e-mezzo-bombana',3,N'Hong Kong, Hong Kong SAR',4,N'Italian')
   ,(42,N'Caprice',N'https://guide.michelin.com/us/en/hong-kong-region/hong-kong/restaurant/caprice',3,N'Hong Kong, Hong Kong SAR',4,N'French Contemporary')
   ,(43,N'Ta Vie',N'https://guide.michelin.com/us/en/hong-kong-region/hong-kong/restaurant/ta-vie',3,N'Hong Kong, Hong Kong SAR',4,N'Innovative')
   ,(44,N'Robuchon au Dôme',N'https://guide.michelin.com/us/en/macau-region/macau/restaurant/robuchon-au-dome',3,N'Macau, Macau SAR',4,N'French Contemporary')
   ,(45,N'T''ang Court',N'https://guide.michelin.com/us/en/hong-kong-region/hong-kong/restaurant/t-ang-court',3,N'Hong Kong, Hong Kong SAR',3,N'Cantonese')
   ,(46,N'Sushi Shikon',N'https://guide.michelin.com/us/en/hong-kong-region/hong-kong/restaurant/sushi-shikon',3,N'Hong Kong, Hong Kong SAR',4,N'Sushi')
   ,(47,N'Amador',N'https://guide.michelin.com/us/en/vienna/wien/restaurant/amador',3,N'Vienna, Austria',4,N'Creative')
   ,(48,N'Steirereck im Stadtpark',N'https://guide.michelin.com/us/en/vienna/wien/restaurant/steirereck-im-stadtpark',3,N'Vienna, Austria',4,N'Creative')

if exists (
    select 1 from @source s
    outer apply (select count(*) n from dbo.cat where cat_grp=@price_grp and catname=replicate(N'$',s.price)) p
    outer apply (select count(*) n from dbo.cat where cat_grp=@cuisine_grp and catname=s.cuisine) c
    where p.n<>1 or c.n<>1
)
    throw 50001, N'Category lookup missing or ambiguous.', 1

update r
set restaurantname=s.restaurantname
   ,stars=s.stars
   ,restaurantlocation=s.restaurantlocation
   ,price_cat=p.catid
   ,price=s.price
   ,cuisine_cat=c.catid
from dbo.restaurant r
join @source s on s.restauranthref=r.restauranthref
join dbo.cat p on p.cat_grp=@price_grp and p.catname=replicate(N'$',s.price)
join dbo.cat c on c.cat_grp=@cuisine_grp and c.catname=s.cuisine

insert into dbo.restaurant
(restaurantname,restauranthref,stars,restaurantlocation,price_cat,price,cuisine_cat)
select s.restaurantname,s.restauranthref,s.stars,s.restaurantlocation,p.catid,s.price,c.catid
from @source s
join dbo.cat p on p.cat_grp=@price_grp and p.catname=replicate(N'$',s.price)
join dbo.cat c on c.cat_grp=@cuisine_grp and c.catname=s.cuisine
where not exists (select 1 from dbo.restaurant r where r.restauranthref=s.restauranthref)
order by s.website_order

commit transaction

select count(*) as page3_records from dbo.restaurant r join @source s on s.restauranthref=r.restauranthref
select * from restaurant
select 48*3
