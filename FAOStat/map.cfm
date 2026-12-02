<cfscript>
request.progress.bar = false;
request.container = 'container-fluid';
request.title = 'FAOSTAT Production';

q = new dbo.proc().exec('q.where_act_qid', form.actid)
countryAliasesJson = fileRead(expandPath('country-aliases.json'), 'utf-8')
include '/Inc/header6.cfm';
</cfscript>

<cfoutput>
<article class="map-layout">
	<header class="theme-primary theme-subtle">
		FAOSTAT commodities by country
	</header>
	<section class="map-panel">
		<form id="commodity-form" class="commodity-list" autocomplete="off">
			<cfloop query="q">
				<label class="commodity-option">
					<input type="radio" name="commodity" value="#qid#" data-qname="#encodeForHTMLAttribute(qname)#">
					<span>#encodeForHTML(qname)#</span>
				</label>
			</cfloop>
		</form>
		<div id="map" aria-label="World map of commodity producers"></div>
	</section>
	<footer class="commodity-footer">
		<div id="commodity-footer-heading">Select a commodity</div>
		<ul id="commodity-footer-list" class="list-unstyled mb-0"></ul>
	</footer>
</article>

<script type="application/json" id="country-aliases">#countryAliasesJson#</script>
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
