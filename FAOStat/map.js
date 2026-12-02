var map = null
var countryFeatures = {}
var selectedCountries = {}
var countryAliases = {}
var requestSeq = 0
var pendingQname = ''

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

function readCountryAliases() {
	var raw = $('#country-aliases').text()
	if (!raw) {
		return {}
	}
	try {
		return JSON.parse(raw)
	} catch (err) {
		return {}
	}
}

function mapCountryName(ansname) {
	var name = String(ansname || '').trim()
	if (!name) {
		return ''
	}
	if (countryAliases[name]) {
		return countryAliases[name]
	}
	return name
}

function initMap() {
	countryAliases = readCountryAliases()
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
	var name = feature.getProperty('name')
	if (name && selectedCountries[name]) {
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

	$('input[name=commodity]').on('change', commodity_change)

	var first = $('input[name=commodity]').first()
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

function commodity_change() {
	var $input = $(this)
	var qid = String($input.val() || '').trim()
	var qname = String($input.data('qname') || '').trim()
	if (!qid) {
		return
	}
	loadCommodityCountries(qid, qname)
}

function loadCommodityCountries(qid, qname) {
	var seq = ++requestSeq
	pendingQname = qname
	$.getJSON('ans.cfm', { qid: qid })
		.done(ans_done)
		.fail(ans_fail)

	function ans_done(rows) {
		if (seq !== requestSeq) {
			return
		}
		highlightCountries(rows || [], pendingQname)
	}

	function ans_fail(xhr, status, error) {
		if (seq !== requestSeq) {
			return
		}
		caught('ans.cfm')({
			status: xhr && xhr.status,
			message: error || status || 'Request failed'
		})
	}
}

function highlightCountries(rows, qname) {
	selectedCountries = {}
	var matched = []
	var unmatched = []

	$.each(rows, each_row)
	map.data.setStyle(feature_style)
	showCountryList(qname, matched, unmatched)
	fitSelectedCountries(matched)

	function each_row(index, row) {
		var ansname = String(row.ansname || row.ANSNAME || '').trim()
		var geoName = mapCountryName(ansname)
		var item = {
			ansname: ansname,
			geoName: geoName,
			anssort: rowValue(row, 'anssort')
		}
		if (geoName && countryFeatures[geoName]) {
			selectedCountries[geoName] = true
			matched.push(item)
		} else {
			unmatched.push(item)
		}
	}
}

function rowValue(row, key) {
	if (!row) {
		return ''
	}
	if (Object.prototype.hasOwnProperty.call(row, key) && row[key] !== null && typeof row[key] !== 'undefined') {
		return row[key]
	}
	var upper = key.toUpperCase()
	if (Object.prototype.hasOwnProperty.call(row, upper) && row[upper] !== null && typeof row[upper] !== 'undefined') {
		return row[upper]
	}
	return ''
}

function fitSelectedCountries(matched) {
	if (!matched.length) {
		map.setCenter({ lat: 20, lng: 0 })
		map.setZoom(3)
		return
	}

	var top = topProducer(matched)
	var feature = top && countryFeatures[top.geoName]
	if (!feature) {
		map.setCenter({ lat: 20, lng: 0 })
		map.setZoom(3)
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

function topProducer(matched) {
	var top = null
	var topValue = null
	$.each(matched, each_matched)
	return top

	function each_matched(index, item) {
		var value = Number(item.anssort)
		if (!isFinite(value)) {
			value = -Infinity
		}
		if (top === null || value > topValue) {
			top = item
			topValue = value
		}
	}
}

function showCountryList(qname, matched, unmatched) {
	var total = matched.length + unmatched.length
	var heading = (qname || 'Commodity') + ' (' + total + ')'
	var $list = $('#commodity-footer-list').empty()

	$('#commodity-footer-heading').text(heading)
	$.each(matched, append_country)
	$.each(unmatched, append_country)

	function append_country(index, item) {
		var label = item.ansname
		if (item.anssort !== '' && item.anssort !== null && typeof item.anssort !== 'undefined') {
			label += ' (' + formatAnssort(item.anssort) + ')'
		}
		$list.append($('<li></li>').text(label))
	}
}

function formatAnssort(value) {
	var number = Number(value)
	if (!isFinite(number)) {
		return String(value)
	}
	return number.toLocaleString('en-US')
}

function googleMapsError() {
	$('#map').text('Google Maps could not be loaded. Check your API key.')
}

if (typeof googleMapsLoaded !== 'undefined' && googleMapsLoaded) {
	initMap()
}
