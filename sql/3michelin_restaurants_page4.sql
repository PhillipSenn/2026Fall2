-- PAGE 4 (LAST PAGE) from the supplied Michelin Guide HTML.
-- 17 records in website order. Category references use individual cat.catid.
set xact_abort on
begin transaction
declare @price_grp int = 901
       ,@cuisine_grp int = 902

if not exists(select 1 from dbo.cat where cat_grp=@price_grp and catname=N'$$$$')
    insert into dbo.cat(cat_grp,catname) values(@price_grp,N'$$$$')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Creative')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Creative')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Creative British')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Creative British')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'French')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'French')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Korean')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Korean')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Modern British')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Modern British')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Modern Cuisine')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Modern Cuisine')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Sushi')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Sushi')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Traditional Cuisine')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Traditional Cuisine')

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
    (1,N'Le Pré Catelan',N'https://guide.michelin.com/us/en/ile-de-france/paris/restaurant/le-pre-catelan',3,N'Paris, France',4,N'Creative')
   ,(2,N'Pierre Gagnaire',N'https://guide.michelin.com/us/en/ile-de-france/paris/restaurant/pierre-gagnaire6112',3,N'Paris, France',4,N'Creative')
   ,(3,N'Arpège',N'https://guide.michelin.com/us/en/ile-de-france/paris/restaurant/arpege',3,N'Paris, France',4,N'Creative')
   ,(4,N'Alléno Paris au Pavillon Ledoyen',N'https://guide.michelin.com/us/en/ile-de-france/paris/restaurant/alleno-paris-au-pavillon-ledoyen',3,N'Paris, France',4,N'Creative')
   ,(5,N'Mirazur',N'https://guide.michelin.com/us/en/provence-alpes-cote-dazur/menton/restaurant/mirazur',3,N'Menton, France',4,N'Creative')
   ,(6,N'Mingles',N'https://guide.michelin.com/us/en/seoul-capital-area/kr-seoul/restaurant/mingles',3,N'Seoul, South Korea',4,N'Korean')
   ,(7,N'L''Enclume',N'https://guide.michelin.com/us/en/cumbria/cartmel/restaurant/l-enclume',3,N'Cartmel, United Kingdom',4,N'Creative British')
   ,(8,N'The Ledbury',N'https://guide.michelin.com/us/en/greater-london/london/restaurant/the-ledbury',3,N'London, United Kingdom',4,N'Modern Cuisine')
   ,(9,N'CORE by Clare Smyth',N'https://guide.michelin.com/us/en/greater-london/london/restaurant/core-by-clare-smyth',3,N'London, United Kingdom',4,N'Modern British')
   ,(10,N'Restaurant Gordon Ramsay',N'https://guide.michelin.com/us/en/greater-london/london/restaurant/restaurant-gordon-ramsay',3,N'London, United Kingdom',4,N'French')
   ,(11,N'Azurmendi',N'https://guide.michelin.com/us/en/pais-vasco/larrabetzu/restaurant/azurmendi',3,N'Larrabetzu, Spain',4,N'Creative')
   ,(12,N'Quique Dacosta',N'https://guide.michelin.com/us/en/comunidad-valenciana/dnia/restaurant/quique-dacosta',3,N'Dénia, Spain',4,N'Creative')
   ,(13,N'Noor',N'https://guide.michelin.com/us/en/andalucia/cordoba/restaurant/noor',3,N'Córdoba, Spain',4,N'Creative')
   ,(14,N'Arzak',N'https://guide.michelin.com/us/en/pais-vasco/es-donostia-san-sebastian/restaurant/arzak',3,N'Donostia / San Sebastián, Spain',4,N'Traditional Cuisine')
   ,(15,N'Disfrutar',N'https://guide.michelin.com/us/en/catalunya/barcelona/restaurant/disfrutar',3,N'Barcelona, Spain',4,N'Creative')
   ,(16,N'El Celler de Can Roca',N'https://guide.michelin.com/us/en/catalunya/girona/restaurant/el-celler-de-can-roca',3,N'Girona, Spain',4,N'Creative')
   ,(17,N'Harutaka',N'https://guide.michelin.com/us/en/tokyo-region/tokyo/restaurant/harutaka',3,N'Tokyo, Japan',4,N'Sushi')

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

select count(*) as page4_records from dbo.restaurant r join @source s on s.restauranthref=r.restauranthref
select restaurantid,restaurantname,restauranthref,stars,restaurantlocation,price,catname 
from restaurant
join cat on cuisine_cat=catid
order by price,restaurantid
select