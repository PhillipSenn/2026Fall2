<cfscript>
request.progress.bar = false;
request.container = 'container-fluid';
request.title = 'Spice Jungle Origins';

q = new dbo.proc().exec('q.where_act', form.actid);
countryAliasesJson = fileRead(expandPath('country-aliases.json'), 'utf-8');
include '/Inc/header6.cfm';
</cfscript>

<cfoutput>
<article class="map-layout">
	<header class="theme-primary theme-subtle">
		Spice Jungle origins by spice
	</header>
	<section class="map-panel">
		<aside class="spice-sidebar">
			<form id="spice-form" class="spice-list" autocomplete="off">
				<cfloop query="q">
					<label class="spice-option">
						<input type="radio" name="spice" value="#qid#">
						<span>#encodeForHTML(qname)#</span>
					</label>
				</cfloop>
			</form>
			<footer class="spice-footer">
				<ol id="spice-footer-list" class="mb-0"></ol>
			</footer>
		</aside>
		<div id="map" aria-label="World map of spice countries of origin"></div>
	</section>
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
