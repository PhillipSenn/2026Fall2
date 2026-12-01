drop table restaurant
-- Replacement PAGE 1 from the newly supplied Michelin Guide HTML.
-- 48 records in original website order; original Page 1 is not used.
-- Individual cat.catid references are stored in price_cat and cuisine_cat.
-- Reuse category groups 901 (price) and 902 (cuisine) from Page 2.
set xact_abort on
begin transaction
declare @price_grp int = 901
       ,@cuisine_grp int = 902

if not exists(select 1 from dbo.cat where cat_grp=@price_grp and catname=N'$$$')
    insert into dbo.cat(cat_grp,catname) values(@price_grp,N'$$$')
if not exists(select 1 from dbo.cat where cat_grp=@price_grp and catname=N'$$$$')
    insert into dbo.cat(cat_grp,catname) values(@price_grp,N'$$$$')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Asian')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Asian')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Cantonese')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Cantonese')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Classic Cuisine')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Classic Cuisine')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Classic French')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Classic French')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Contemporary')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Contemporary')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Creative')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Creative')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Fish and Seafood')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Fish and Seafood')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'French')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'French')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'French Contemporary')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'French Contemporary')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'German')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'German')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Innovative')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Innovative')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Italian Contemporary')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Italian Contemporary')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Japanese')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Japanese')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Mexican')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Mexican')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Modern Cuisine')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Modern Cuisine')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Seafood')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Seafood')
if not exists(select 1 from dbo.cat where cat_grp=@cuisine_grp and catname=N'Singaporean')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_grp,N'Singaporean')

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
--alter table restaurant
--add restaurant_img nvarchar(2048)
declare @source table
(website_order int not null primary key, restaurantname nvarchar(250), restauranthref nvarchar(450), stars int, restaurantlocation nvarchar(250), price int, cuisine nvarchar(250))
insert into @source(website_order,restaurantname,restauranthref,stars,restaurantlocation,price,cuisine) values
    (1,N'La Rei Natura by Michelangelo Mammoliti',N'https://guide.michelin.com/us/en/piemonte/serralunga-d-alba/restaurant/la-rei-natura-by-michelangelo-mammoliti',3,N'Serralunga d''Alba, Italy',4,N'Creative')
   ,(2,N'Le Palais',N'https://guide.michelin.com/us/en/taipei-region/taipei/restaurant/le-palais',3,N'Taipei, Taiwan Region',3,N'Cantonese')
   ,(3,N'SingleThread',N'https://guide.michelin.com/us/en/california/healdsburg/restaurant/singlethread',3,N'Healdsburg, CA, USA',4,N'Contemporary')
   ,(4,N'Schwarzwaldstube',N'https://guide.michelin.com/us/en/baden-wurttemberg/baiersbronn/restaurant/schwarzwaldstube',3,N'Baiersbronn, Germany',4,N'Classic French')
   ,(5,N'Amber',N'https://guide.michelin.com/us/en/hong-kong-region/hong-kong/restaurant/amber569032',3,N'Hong Kong, Hong Kong SAR',4,N'French Contemporary')
   ,(6,N'Troisgros - Le Bois sans Feuilles',N'https://guide.michelin.com/us/en/auvergne-rhone-alpes/ouches/restaurant/troisgros-le-bois-sans-feuilles',3,N'Ouches, France',4,N'Creative')
   ,(7,N'Assiette Champenoise',N'https://guide.michelin.com/us/en/grand-est/reims/restaurant/assiette-champenoise',3,N'Reims, France',4,N'Modern Cuisine')
   ,(8,N'Épicure',N'https://guide.michelin.com/us/en/ile-de-france/paris/restaurant/epicure',3,N'Paris, France',4,N'Modern Cuisine')
   ,(9,N'Le Gabriel - La Réserve Paris',N'https://guide.michelin.com/us/en/ile-de-france/paris/restaurant/le-gabriel476630',3,N'Paris, France',4,N'Creative')
   ,(10,N'Le Petit Nice',N'https://guide.michelin.com/us/en/provence-alpes-cote-dazur/marseille/restaurant/le-petit-nice',3,N'Marseille, France',4,N'Fish and Seafood')
   ,(11,N'Flocons de Sel',N'https://guide.michelin.com/us/en/auvergne-rhone-alpes/megve/restaurant/flocons-de-sel',3,N'Megève, France',4,N'Modern Cuisine')
   ,(12,N'Maison Lameloise',N'https://guide.michelin.com/us/en/bourgogne-franche-comte/chagny/restaurant/maison-lameloise',3,N'Chagny, France',4,N'Modern Cuisine')
   ,(13,N'Les Prés d''Eugénie - Michel Guérard',N'https://guide.michelin.com/us/en/nouvelle-aquitaine/eugnie-les-bains/restaurant/les-pres-d-eugenie-michel-guerard',3,N'Eugénie-les-Bains, France',4,N'Classic Cuisine')
   ,(14,N'Alain Ducasse at The Dorchester',N'https://guide.michelin.com/us/en/greater-london/london/restaurant/alain-ducasse-at-the-dorchester',3,N'London, United Kingdom',4,N'French')
   ,(15,N'Hélène Darroze at The Connaught',N'https://guide.michelin.com/us/en/greater-london/london/restaurant/helene-darroze-at-the-connaught',3,N'London, United Kingdom',4,N'Modern Cuisine')
   ,(16,N'Atrio',N'https://guide.michelin.com/us/en/extremadura/cceres/restaurant/atrio',3,N'Cáceres, Spain',4,N'Creative')
   ,(17,N'ABaC',N'https://guide.michelin.com/us/en/catalunya/barcelona/restaurant/abac',3,N'Barcelona, Spain',4,N'Creative')
   ,(18,N'Akelaŕe',N'https://guide.michelin.com/us/en/pais-vasco/es-donostia-san-sebastian/restaurant/akelare',3,N'Donostia / San Sebastián, Spain',4,N'Creative')
   ,(19,N'Lasarte',N'https://guide.michelin.com/us/en/catalunya/barcelona/restaurant/lasarte',3,N'Barcelona, Spain',4,N'Creative')
   ,(20,N'Casa Perbellini 12 Apostoli',N'https://guide.michelin.com/us/en/veneto/verona/restaurant/casa-perbellini',3,N'Verona, Italy',4,N'Creative')
   ,(21,N'Le Calandre',N'https://guide.michelin.com/us/en/veneto/rubano/restaurant/le-calandre',3,N'Rubano, Italy',4,N'Creative')
   ,(22,N'Enrico Bartolini al Mudec',N'https://guide.michelin.com/us/en/lombardia/milano/restaurant/enrico-bartolini-al-mudec',3,N'Milan, Italy',4,N'Creative')
   ,(23,N'Da Vittorio',N'https://guide.michelin.com/us/en/lombardia/brusaporto/restaurant/da-vittorio',3,N'Brusaporto, Italy',4,N'Italian Contemporary')
   ,(24,N'Atelier Moessmer Norbert Niederkofler',N'https://guide.michelin.com/us/en/trentino-alto-adige/brunico/restaurant/atelier-moessmer-norbert-niederkofler',3,N'Brunico, Italy',4,N'Creative')
   ,(25,N'Sühring',N'https://guide.michelin.com/us/en/bangkok-region/bangkok/restaurant/suhring',3,N'Bangkok, Thailand',4,N'German')
   ,(26,N'Odette',N'https://guide.michelin.com/us/en/singapore-region/singapore/restaurant/odette',3,N'Singapore',4,N'French Contemporary')
   ,(27,N'Les Amis',N'https://guide.michelin.com/us/en/singapore-region/singapore/restaurant/les-amis',3,N'Singapore',4,N'French')
   ,(28,N'JL STUDIO',N'https://guide.michelin.com/us/en/taichung-region/taichung/restaurant/jl-studio',3,N'Taichung, Taiwan Region',4,N'Singaporean')
   ,(29,N'Enclos',N'https://guide.michelin.com/us/en/california/sonoma/restaurant/enclos',3,N'Sonoma, CA, USA',4,N'Contemporary')
   ,(30,N'Somni',N'https://guide.michelin.com/us/en/california/west-hollywood/restaurant/somni',3,N'West Hollywood, CA, USA',4,N'Contemporary')
   ,(31,N'Quince',N'https://guide.michelin.com/us/en/california/san-francisco/restaurant/quince',3,N'San Francisco, CA, USA',4,N'Contemporary')
   ,(32,N'Californios',N'https://guide.michelin.com/us/en/california/san-francisco/restaurant/californios',3,N'San Francisco, CA, USA',4,N'Mexican')
   ,(33,N'Addison',N'https://guide.michelin.com/us/en/california/us-san-diego/restaurant/addison',3,N'San Diego, CA, USA',4,N'Contemporary')
   ,(34,N'Providence',N'https://guide.michelin.com/us/en/california/us-los-angeles/restaurant/providence',3,N'Los Angeles, CA, USA',4,N'Seafood')
   ,(35,N'Benu',N'https://guide.michelin.com/us/en/california/san-francisco/restaurant/benu',3,N'San Francisco, CA, USA',4,N'Asian')
   ,(36,N'Atelier Crenn',N'https://guide.michelin.com/us/en/california/san-francisco/restaurant/atelier-crenn',3,N'San Francisco, CA, USA',4,N'Contemporary')
   ,(37,N'The French Laundry',N'https://guide.michelin.com/us/en/california/yountville/restaurant/the-french-laundry',3,N'Yountville, CA, USA',4,N'Contemporary')
   ,(38,N'Rutz',N'https://guide.michelin.com/us/en/berlin-region/berlin/restaurant/rutz',3,N'Berlin, Germany',4,N'Modern Cuisine')
   ,(39,N'Geranium',N'https://guide.michelin.com/us/en/capital-region/copenhagen/restaurant/geranium',3,N'Copenhagen, Denmark',4,N'Creative')
   ,(40,N'Mizai',N'https://guide.michelin.com/us/en/kyoto-region/kyoto/restaurant/mizai',3,N'Kyoto, Japan',4,N'Japanese')
   ,(41,N'Gion Sasaki',N'https://guide.michelin.com/us/en/kyoto-region/kyoto/restaurant/gion-sasaki',3,N'Kyoto, Japan',4,N'Japanese')
   ,(42,N'Taian',N'https://guide.michelin.com/us/en/osaka-region/osaka/restaurant/taian',3,N'Osaka, Japan',3,N'Japanese')
   ,(43,N'HAJIME',N'https://guide.michelin.com/us/en/osaka-region/osaka/restaurant/hajime',3,N'Osaka, Japan',4,N'Innovative')
   ,(44,N'Hyotei',N'https://guide.michelin.com/us/en/kyoto-region/kyoto/restaurant/hyotei',3,N'Kyoto, Japan',4,N'Japanese')
   ,(45,N'Kashiwaya Osaka Senriyama',N'https://guide.michelin.com/us/en/osaka-region/osaka/restaurant/kashiwaya-osaka-senriyama',3,N'Osaka, Japan',3,N'Japanese')
   ,(46,N'Isshisoden Nakamura',N'https://guide.michelin.com/us/en/kyoto-region/kyoto/restaurant/isshisoden-nakamura',3,N'Kyoto, Japan',4,N'Japanese')
   ,(47,N'Forum',N'https://guide.michelin.com/us/en/hong-kong-region/hong-kong/restaurant/forum',3,N'Hong Kong, Hong Kong SAR',4,N'Cantonese')
   ,(48,N'Kei',N'https://guide.michelin.com/us/en/ile-de-france/paris/restaurant/kei',3,N'Paris, France',4,N'Modern Cuisine')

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

select count(*) as page1_records from dbo.restaurant r join @source s on s.restauranthref=r.restauranthref
