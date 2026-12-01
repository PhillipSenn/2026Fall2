-- Restaurants are inserted in the exact order of the supplied Michelin page.
-- Existing rows retain their current restaurantid; to change existing IDs requires rebuilding/reseeding.
-- CORRECTED: price_cat and cuisine_cat contain individual dbo.cat.catid values.
-- Extracted from second supplied Michelin Guide HTML; 48 restaurant cards
-- Reuses the same cat_grp values (901/902) as the first import script.
-- Set these to the same group IDs used for the previous page.
declare @price_cat int = 901
       ,@cuisine_cat int = 902

set xact_abort on
begin transaction

-- Add categories from this page only when missing.
if not exists (select 1 from dbo.cat where cat_grp=@price_cat and catname=N'$$$$')
    insert into dbo.cat(cat_grp,catname) values(@price_cat,N'$$$$')
if not exists (select 1 from dbo.cat where cat_grp=@cuisine_cat and catname=N'Chinese')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_cat,N'Chinese')
if not exists (select 1 from dbo.cat where cat_grp=@cuisine_cat and catname=N'Classic French')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_cat,N'Classic French')
if not exists (select 1 from dbo.cat where cat_grp=@cuisine_cat and catname=N'Contemporary')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_cat,N'Contemporary')
if not exists (select 1 from dbo.cat where cat_grp=@cuisine_cat and catname=N'Creative')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_cat,N'Creative')
if not exists (select 1 from dbo.cat where cat_grp=@cuisine_cat and catname=N'Creative French')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_cat,N'Creative French')
if not exists (select 1 from dbo.cat where cat_grp=@cuisine_cat and catname=N'Fish and Seafood')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_cat,N'Fish and Seafood')
if not exists (select 1 from dbo.cat where cat_grp=@cuisine_cat and catname=N'French')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_cat,N'French')
if not exists (select 1 from dbo.cat where cat_grp=@cuisine_cat and catname=N'Japanese')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_cat,N'Japanese')
if not exists (select 1 from dbo.cat where cat_grp=@cuisine_cat and catname=N'Japanese Contemporary')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_cat,N'Japanese Contemporary')
if not exists (select 1 from dbo.cat where cat_grp=@cuisine_cat and catname=N'Korean')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_cat,N'Korean')
if not exists (select 1 from dbo.cat where cat_grp=@cuisine_cat and catname=N'Mediterranean Cuisine')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_cat,N'Mediterranean Cuisine')
if not exists (select 1 from dbo.cat where cat_grp=@cuisine_cat and catname=N'Modern Cuisine')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_cat,N'Modern Cuisine')
if not exists (select 1 from dbo.cat where cat_grp=@cuisine_cat and catname=N'Modern French')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_cat,N'Modern French')
if not exists (select 1 from dbo.cat where cat_grp=@cuisine_cat and catname=N'Seafood')
    insert into dbo.cat(cat_grp,catname) values(@cuisine_cat,N'Seafood')

-- Create restaurant table if needed.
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
    create unique index UX_restaurant_href on dbo.restaurant(restauranthref)
end

-- Upsert using the restaurant URL as the stable key.
declare @source table
(website_order int not null primary key, restaurantname nvarchar(250), restauranthref nvarchar(1000), stars int, restaurantlocation nvarchar(250), price int, cuisine nvarchar(250))
insert into @source(website_order,restaurantname,restauranthref,stars,restaurantlocation,price,cuisine) values
    (1,N'AM par Alexandre Mazzia',N'https://guide.michelin.com/us/en/provence-alpes-cote-dazur/marseille/restaurant/am-par-alexandre-mazzia',3,N'Marseille, France',4,N'Creative')
   ,(2,N'La Villa Madie',N'https://guide.michelin.com/us/en/provence-alpes-cote-dazur/cassis/restaurant/la-villa-madie',3,N'Cassis, France',4,N'Creative')
   ,(3,N'Waterside Inn',N'https://guide.michelin.com/us/en/windsor-and-maidenhead/bray/restaurant/waterside-inn',3,N'Bray, United Kingdom',4,N'Classic French')
   ,(4,N'Sketch, The Lecture Room and Library',N'https://guide.michelin.com/us/en/greater-london/london/restaurant/sketch-the-lecture-room-library',3,N'London, United Kingdom',4,N'Modern French')
   ,(5,N'The Fat Duck',N'https://guide.michelin.com/us/en/windsor-and-maidenhead/bray/restaurant/fat-duck',3,N'Bray, United Kingdom',4,N'Creative')
   ,(6,N'Cenador de Amós',N'https://guide.michelin.com/us/en/cantabria/villaverde-de-pontones/restaurant/cenador-de-amos',3,N'Villaverde de Pontones, Spain',4,N'Modern Cuisine')
   ,(7,N'Martín Berasategui',N'https://guide.michelin.com/us/en/pais-vasco/lasarte-oria/restaurant/martin-berasategui',3,N'Lasarte - Oria, Spain',4,N'Creative')
   ,(8,N'Aponiente',N'https://guide.michelin.com/us/en/andalucia/el-puerto-de-santa-maria/restaurant/aponiente',3,N'El Puerto de Santa María, Spain',4,N'Creative')
   ,(9,N'Casa Marcial',N'https://guide.michelin.com/us/en/principado-de-asturias/arriondas/restaurant/casa-marcial',3,N'Arriondas, Spain',4,N'Creative')
   ,(10,N'Cocina Hermanos Torres',N'https://guide.michelin.com/us/en/catalunya/barcelona/restaurant/cocina-hermanos-torres',3,N'Barcelona, Spain',4,N'Creative')
   ,(11,N'Sushi Sho',N'https://guide.michelin.com/us/en/new-york-state/new-york/restaurant/sushi-sho-1213976',3,N'New York, NY, USA',4,N'Japanese')
   ,(12,N'Le Bernardin',N'https://guide.michelin.com/us/en/new-york-state/new-york/restaurant/le-bernardin',3,N'New York, NY, USA',4,N'Seafood')
   ,(13,N'Jungsik New York',N'https://guide.michelin.com/us/en/new-york-state/new-york/restaurant/jungsik-new-york',3,N'New York, NY, USA',4,N'Korean')
   ,(14,N'Per Se',N'https://guide.michelin.com/us/en/new-york-state/new-york/restaurant/per-se',3,N'New York, NY, USA',4,N'Contemporary')
   ,(15,N'Eleven Madison Park',N'https://guide.michelin.com/us/en/new-york-state/new-york/restaurant/eleven-madison-park',3,N'New York, NY, USA',4,N'Contemporary')
   ,(16,N'Smyth',N'https://guide.michelin.com/us/en/illinois/chicago/restaurant/smyth',3,N'Chicago, IL, USA',4,N'Contemporary')
   ,(17,N'Kanda',N'https://guide.michelin.com/us/en/tokyo-region/tokyo/restaurant/kanda',3,N'Tokyo, Japan',4,N'Japanese')
   ,(18,N'Azabu Kadowaki',N'https://guide.michelin.com/us/en/tokyo-region/tokyo/restaurant/azabu-kadowaki',3,N'Tokyo, Japan',4,N'Japanese')
   ,(19,N'Myojaku',N'https://guide.michelin.com/us/en/tokyo-region/tokyo/restaurant/myojaku',3,N'Tokyo, Japan',4,N'Japanese')
   ,(20,N'L''OSIER',N'https://guide.michelin.com/us/en/tokyo-region/tokyo/restaurant/l-osier',3,N'Tokyo, Japan',4,N'French')
   ,(21,N'L''Effervescence',N'https://guide.michelin.com/us/en/tokyo-region/tokyo/restaurant/l-effervescence',3,N'Tokyo, Japan',4,N'French')
   ,(22,N'RyuGin',N'https://guide.michelin.com/us/en/tokyo-region/tokyo/restaurant/ryugin-1194232',3,N'Tokyo, Japan',4,N'Japanese')
   ,(23,N'Joël Robuchon',N'https://guide.michelin.com/us/en/tokyo-region/tokyo/restaurant/joel-robuchon-1193981',3,N'Tokyo, Japan',4,N'French')
   ,(24,N'Sazenka',N'https://guide.michelin.com/us/en/tokyo-region/tokyo/restaurant/sazenka',3,N'Tokyo, Japan',4,N'Chinese')
   ,(25,N'Quintessence',N'https://guide.michelin.com/us/en/tokyo-region/tokyo/restaurant/quintessence-1193907',3,N'Tokyo, Japan',4,N'French')
   ,(26,N'Kagurazaka Ishikawa',N'https://guide.michelin.com/us/en/tokyo-region/tokyo/restaurant/kagurazaka-ishikawa',3,N'Tokyo, Japan',4,N'Japanese')
   ,(27,N'Villa Crespi',N'https://guide.michelin.com/us/en/piemonte/orta-san-giulio/restaurant/villa-crespi',3,N'Orta San Giulio, Italy',4,N'Creative')
   ,(28,N'Cheval Blanc by Peter Knogl',N'https://guide.michelin.com/us/en/basel-stadt/basel/restaurant/cheval-blanc-by-peter-knogl',3,N'Basel, Switzerland',4,N'Classic French')
   ,(29,N'Schloss Schauenstein',N'https://guide.michelin.com/us/en/graubunden/frstenau/restaurant/schloss-schauenstein',3,N'Fürstenau, Switzerland',4,N'Creative')
   ,(30,N'The Japanese Restaurant',N'https://guide.michelin.com/us/en/uri/andermatt/restaurant/the-japanese-restaurant',3,N'Andermatt, Switzerland',4,N'Japanese Contemporary')
   ,(31,N'De Librije',N'https://guide.michelin.com/us/en/overijssel/zwolle/restaurant/de-librije',3,N'Zwolle, Netherlands',4,N'Modern Cuisine')
   ,(32,N'Restaurant Bareiss',N'https://guide.michelin.com/us/en/baden-wurttemberg/baiersbronn/restaurant/restaurant-bareiss',3,N'Baiersbronn, Germany',4,N'Classic French')
   ,(33,N'Restaurant Haerlin',N'https://guide.michelin.com/us/en/hamburg-region/hamburg/restaurant/haerlin',3,N'Hamburg, Germany',4,N'Creative French')
   ,(34,N'Victor''s Fine Dining by christian bau',N'https://guide.michelin.com/us/en/saarland/perl/restaurant/victor-s-fine-dining-by-christian-bau',3,N'Perl, Germany',4,N'Creative')
   ,(35,N'RE-NAA',N'https://guide.michelin.com/us/en/rogaland/stavanger/restaurant/re-naa',3,N'Stavanger, Norway',4,N'Creative')
   ,(36,N'La Vague d''Or - Cheval Blanc St-Tropez',N'https://guide.michelin.com/us/en/provence-alpes-cote-dazur/saint-tropez/restaurant/la-vague-d-or-cheval-blanc-st-tropez',3,N'Saint-Tropez, France',4,N'Creative')
   ,(37,N'Pic',N'https://guide.michelin.com/us/en/auvergne-rhone-alpes/valence/restaurant/pic',3,N'Valence, France',4,N'Creative')
   ,(38,N'Le Louis XV - Alain Ducasse à l''Hôtel de Paris',N'https://guide.michelin.com/us/en/monaco-region/monaco/restaurant/le-louis-xv-alain-ducasse-a-l-hotel-de-paris',3,N'Monaco, Principality of Monaco',4,N'Mediterranean Cuisine')
   ,(39,N'Christopher Coutanceau',N'https://guide.michelin.com/us/en/nouvelle-aquitaine/la-rochelle/restaurant/christopher-coutanceau',3,N'La Rochelle, France',4,N'Fish and Seafood')
   ,(40,N'Le Cinq',N'https://guide.michelin.com/us/en/ile-de-france/paris/restaurant/le-cinq6102',3,N'Paris, France',4,N'Modern Cuisine')
   ,(41,N'Restaurant Marcon',N'https://guide.michelin.com/us/en/auvergne-rhone-alpes/saint-bonnet-le-froid/restaurant/restaurant-marcon',3,N'Saint-Bonnet-le-Froid, France',4,N'Creative')
   ,(42,N'Le 1947 à Cheval Blanc',N'https://guide.michelin.com/us/en/auvergne-rhone-alpes/courchevel/restaurant/le-1947',3,N'Courchevel, France',4,N'Creative')
   ,(43,N'Les Morainières',N'https://guide.michelin.com/us/en/auvergne-rhone-alpes/jongieux/restaurant/les-morainieres',3,N'Jongieux, France',4,N'Creative')
   ,(44,N'Le Coquillage',N'https://guide.michelin.com/us/en/bretagne/saint-mloir-des-ondes/restaurant/le-coquillage',3,N'Saint-Méloir-des-Ondes, France',4,N'Creative')
   ,(45,N'Auberge du Vieux Puits',N'https://guide.michelin.com/us/en/occitanie/fontjoncouse/restaurant/auberge-du-vieux-puits',3,N'Fontjoncouse, France',4,N'Creative')
   ,(46,N'L''Oustau de Baumanière',N'https://guide.michelin.com/us/en/provence-alpes-cote-dazur/les-baux-de-provence/restaurant/l-oustau-de-baumaniere',3,N'Les Baux-de-Provence, France',4,N'Creative')
   ,(47,N'Le Clos des Sens',N'https://guide.michelin.com/us/en/auvergne-rhone-alpes/annecy/restaurant/le-clos-des-sens',3,N'Annecy, France',4,N'Creative')
   ,(48,N'La Marine',N'https://guide.michelin.com/us/en/pays-de-la-loire/l-herbaudire/restaurant/la-marine3780',3,N'L''Herbaudière, France',4,N'Creative')

-- Abort if category mappings are missing or ambiguous.
if exists (
    select 1 from @source s
    outer apply (select count(*) n from dbo.cat where cat_grp=@price_cat and catname=replicate(N'$',s.price)) p
    outer apply (select count(*) n from dbo.cat where cat_grp=@cuisine_cat and catname=s.cuisine) c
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
join dbo.cat p on p.cat_grp=@price_cat and p.catname=replicate(N'$',s.price)
join dbo.cat c on c.cat_grp=@cuisine_cat and c.catname=s.cuisine

insert into dbo.restaurant
(restaurantname,restauranthref,stars,restaurantlocation,price_cat,price,cuisine_cat)
select s.restaurantname,s.restauranthref,s.stars,s.restaurantlocation,p.catid,s.price,c.catid
from @source s
join dbo.cat p on p.cat_grp=@price_cat and p.catname=replicate(N'$',s.price)
join dbo.cat c on c.cat_grp=@cuisine_cat and c.catname=s.cuisine
where not exists (select 1 from dbo.restaurant r where r.restauranthref=s.restauranthref)
order by s.website_order

commit transaction

select count(*) as restaurants_in_database from dbo.restaurant where restauranthref like N'https://guide.michelin.com/%'
