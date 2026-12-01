<cfscript>
param form.actid = 365;
param form.stars = 3;
request.progress.bar = false;
request.container = 'container-fluid';

stars = val(form.stars);
if (stars != 2 && stars != 3) {
	stars = 3;
}
starParams = {stars: {value: stars, cfsqltype: 'cf_sql_integer'}};

restaurants = queryExecute('
	select r.*
		,ci.cityname
		,re.regionname
		,co.countryname
		,co.countrycode
		,cuisine.catname as cuisine
		,currency.catname as currency
	from restaurant r
	left join city ci on r.restaurant_city = ci.cityid
	left join region re on r.restaurant_region = re.regionid
	left join country co on r.restaurant_country = co.countryid
	left join cat cuisine on r.cuisine_cat = cuisine.catid
	left join cat currency on r.price_cat = currency.catid
	where r.stars = :stars
	order by r.restaurantname
', starParams);

gallery = queryExecute('
	select g.gallery_restaurant
		,g.gallery_img
		,c.catname as gallery_catname
	from gallery g
	join restaurant r on g.gallery_restaurant = r.restaurantid
	left join cat c on g.gallery_cat = c.catid
	where r.stars = :stars
	order by g.galleryid
', starParams);

chefs = queryExecute('
	select ch.chef_restaurant
		,ch.chefname
	from chef ch
	join restaurant r on ch.chef_restaurant = r.restaurantid
	where r.stars = :stars
	order by ch.chefid
', starParams);

galleryByRest = {};
for (row in gallery) {
	rid = toString(row.gallery_restaurant);
	if (!structKeyExists(galleryByRest, rid)) {
		galleryByRest[rid] = [];
	}
	arrayAppend(galleryByRest[rid], {
		img: row.gallery_img,
		cat: isNull(row.gallery_catname) ? '' : row.gallery_catname
	});
}

chefsByRest = {};
for (row in chefs) {
	rid = toString(row.chef_restaurant);
	if (!structKeyExists(chefsByRest, rid)) {
		chefsByRest[rid] = [];
	}
	arrayAppend(chefsByRest[rid], row.chefname);
}

places = [];
for (row in restaurants) {
	rid = toString(row.restaurantid);
	arrayAppend(places, {
		id: row.restaurantid,
		name: row.restaurantname,
		href: row.restauranthref,
		stars: row.stars,
		price: isNull(row.price) ? 0 : row.price,
		currency: isNull(row.currency) ? '' : row.currency,
		cuisine: isNull(row.cuisine) ? '' : row.cuisine,
		city: isNull(row.cityname) ? '' : row.cityname,
		region: isNull(row.regionname) ? '' : row.regionname,
		country: isNull(row.countryname) ? '' : row.countryname,
		lat: val(row.lat),
		lng: val(row.lng),
		img: isNull(row.restaurant_img) ? '' : row.restaurant_img,
		chefs: structKeyExists(chefsByRest, rid) ? chefsByRest[rid] : [],
		gallery: structKeyExists(galleryByRest, rid) ? galleryByRest[rid] : []
	});
}

include '/Inc/header6.cfm';
</cfscript>

<cfoutput>
<div class="star-toggle" role="group" aria-label="Michelin star filter">
	<a class="btn btn-sm <cfif stars eq 2>btn-danger<cfelse>btn-outline-danger</cfif>"
		href="maps.cfm?actid=#form.actid#&amp;stars=2&amp;id=#request.usr.id#">★★</a>
	<a class="btn btn-sm <cfif stars eq 3>btn-danger<cfelse>btn-outline-danger</cfif>"
		href="maps.cfm?actid=#form.actid#&amp;stars=3&amp;id=#request.usr.id#">★★★</a>
</div>
<div id="map" aria-label="Map of #stars#-star Michelin restaurants"></div>

<div class="map-backdrop" id="map-backdrop" hidden></div>
<aside class="map-sidebar" id="map-sidebar" aria-label="Restaurant details" aria-hidden="true">
	<button type="button" class="btn btn-sm btn-outline-primary sidebar-close" id="sidebar-close" aria-label="Close">
		<i class="bi bi-x-lg" aria-hidden="true"></i>
	</button>
	<div class="sidebar-body" id="sidebar-body"></div>
</aside>

<script type="application/json" id="places-data">#serializeJSON(places)#</script>
<cfinclude template="../Google/myGoogleKey.cfm">
<script>
var googleMapsLoaded = false;
function initMap() {
	googleMapsLoaded = true;
}
</script>
<script async onerror="googleMapsError()"
	src="https://maps.googleapis.com/maps/api/js?key=#myGoogleKey#&amp;callback=initMap&amp;loading=async">
</script>
<cfinclude template="/Inc/footer6.cfm">
</cfoutput>
