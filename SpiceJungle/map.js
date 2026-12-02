var map = null
var countryFeatures = {}
var selectedName = ''
var spicesByCountry = {}

function defaultStyle() {
	return {
		fillColor: '#ced4da',
		fillOpacity: 0.25,
		strokeColor: '#6c757d',
		strokeOpacity: 0.7,
		strokeWeight: 1,
		zIndex: 1
	}
}

function selectedStyle() {
	return {
		fillColor: '#0d6efd',
		fillOpacity: 0.55,
		strokeColor: '#0d6efd',
		strokeOpacity: 1,
		strokeWeight: 2,
		zIndex: 2
	}
}

function readSpicesByCountry() {
	var raw = $('#spices-by-country').text()
	if (!raw) {
		return {}
	}
	try {
		return JSON.parse(raw)
	} catch (err) {
		return {}
	}
}

function initMap() {
	spicesByCountry = readSpicesByCountry()
	map = new google.maps.Map($('#map')[0], {
		center: { lat: 20, lng: 0 },
		zoom: 2,
		minZoom: 2,
		gestureHandling: 'greedy',
		mapTypeControl: true,
		streetViewControl: false,
		fullscreenControl: true
	})

	map.data.setStyle(feature_style)
	$.getJSON('countries-map.cfm')
		.done(geojson_done)
		.fail(geojson_fail)
}

function feature_style(feature) {
	if (feature.getProperty('name') === selectedName) {
		return selectedStyle()
	}
	return defaultStyle()
}

function geojson_fail(xhr, status, error) {
	caught('countries-map.cfm')({
		status: xhr && xhr.status,
		message: error || status || 'Request failed'
	})
}

function geojson_done(geojson) {
	var features = map.data.addGeoJson(geojson)
	$.each(features, each_feature)

	$('input[name=country]').on('change', country_change)

	var first = $('input[name=country]').first()
	if (first.length) {
		first.prop('checked', true).trigger('change')
	}
}

function each_feature(index, feature) {
	var name = feature.getProperty('name')
	if (!name) {
		return
	}
	countryFeatures[name] = feature
}

function country_change() {
	highlightCountry(String($(this).val() || '').trim())
}

function highlightCountry(name) {
	selectedName = name
	map.data.setStyle(feature_style)
	showCountrySpices(name)

	var feature = countryFeatures[name]
	if (!feature) {
		return
	}

	var bounds = new google.maps.LatLngBounds()
	feature.getGeometry().forEachLatLng(extend_bounds)
	map.setCenter(bounds.getCenter())
	map.setZoom(3)

	function extend_bounds(latLng) {
		bounds.extend(latLng)
	}
}

function showCountrySpices(name) {
	var spices = spicesByCountry[name] || []
	var heading = name + ' (' + spices.length + ')'
	var $list = $('#spice-footer-list').empty()

	$('#spice-footer-heading').text(heading)
	$.each(spices, append_spice)

	function append_spice(index, spice) {
		var $item = $('<li></li>')
		var $link = $('<a></a>')
			.attr('href', spice.url)
			.attr('target', '_blank')
			.attr('rel', 'noopener noreferrer')
			.text(spice.name)
		$item.append($link)
		if (spice.style) {
			$item.append($('<span class="spice-style"></span>').text(' (' + spice.style + ')'))
		}
		$list.append($item)
	}
}

function googleMapsError() {
	$('#map').text('Google Maps could not be loaded. Check your API key.')
}

if (typeof googleMapsLoaded !== 'undefined' && googleMapsLoaded) {
	initMap()
}
