<cfscript>
request.progress.bar = false;
request.container = 'container-fluid';
request.title = 'Spice Jungle Origins';

countries = deserializeJSON(fileRead(expandPath('countries.json'), 'utf-8'));
spicesByCountryJson = fileRead(expandPath('spices-by-country.json'), 'utf-8');
include '/Inc/header6.cfm';
</cfscript>

<cfoutput>
<article class="map-layout">
	<header class="theme-primary theme-subtle">
		Spice Jungle countries of origin
	</header>
	<section class="map-panel">
		<form id="country-form" class="country-list" autocomplete="off">
			<cfloop array="#countries#" index="country">
				<label class="country-option">
					<input type="radio" name="country" value="#encodeForHTMLAttribute(country.name)#">
					<span>#encodeForHTML(country.name)#</span>
				</label>
			</cfloop>
		</form>
		<div id="map" aria-label="World map of spice countries of origin"></div>
	</section>
	<footer class="spice-footer">
		<div id="spice-footer-heading">Select a country</div>
		<ul id="spice-footer-list" class="list-unstyled mb-0"></ul>
	</footer>
</article>

<script type="application/json" id="spices-by-country">#spicesByCountryJson#</script>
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
</cfoutput>

<cfinclude template="/Inc/footer6.cfm">
