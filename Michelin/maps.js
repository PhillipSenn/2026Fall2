var map = null;
var places = [];
var markers = [];
var activeMarker = null;

function pick(obj, key) {
	if (!obj) {
		return undefined;
	}
	if (obj[key] != null) {
		return obj[key];
	}
	var upper = key.toUpperCase();
	if (obj[upper] != null) {
		return obj[upper];
	}
	return undefined;
}

function normalizePlace(raw) {
	var gallery = pick(raw, 'gallery') || [];
	var chefs = pick(raw, 'chefs') || [];
	return {
		id: pick(raw, 'id'),
		name: pick(raw, 'name') || '',
		href: pick(raw, 'href') || '',
		stars: pick(raw, 'stars') || 0,
		price: pick(raw, 'price') || 0,
		currency: pick(raw, 'currency') || '',
		cuisine: pick(raw, 'cuisine') || '',
		city: pick(raw, 'city') || '',
		region: pick(raw, 'region') || '',
		country: pick(raw, 'country') || '',
		lat: Number(pick(raw, 'lat')),
		lng: Number(pick(raw, 'lng')),
		img: pick(raw, 'img') || '',
		chefs: $.map(chefs, normalizeChef),
		gallery: $.map(gallery, normalizeGallery)
	};
}

function normalizeChef(name) {
	return name;
}

function normalizeGallery(item) {
	return {
		img: pick(item, 'img') || '',
		cat: pick(item, 'cat') || ''
	};
}

function readPlaces() {
	var raw = $('#places-data').text();
	if (!raw) {
		return [];
	}
	try {
		return $.map(JSON.parse(raw), normalizePlace);
	} catch (err) {
		return [];
	}
}

function initMap() {
	places = readPlaces();
	map = new google.maps.Map($('#map')[0], {
		center: { lat: 20, lng: 0 },
		zoom: 3,
		minZoom: 3,
		gestureHandling: 'greedy',
		mapTypeControl: true,
		streetViewControl: false,
		fullscreenControl: true
	});

	var bounds = new google.maps.LatLngBounds();
	var placed = 0;
	$.each(places, each_place);
	if (placed) {
		map.fitBounds(bounds, 48);
	}

	$('#sidebar-close').on('click', closeSidebar);
	$('#map-backdrop').on('click', closeSidebar);
	$(document).on('keydown', keydown_document);

	function each_place(index, place) {
		if (!isFinite(place.lat) || !isFinite(place.lng)) {
			return;
		}
		var position = { lat: place.lat, lng: place.lng };
		var marker = new google.maps.Marker({
			map: map,
			position: position,
			title: place.name,
			icon: {
				path: google.maps.SymbolPath.CIRCLE,
				scale: 7,
				fillColor: '#c41200',
				fillOpacity: 1,
				strokeColor: '#ffffff',
				strokeWeight: 2
			}
		});
		marker.place = place;
		marker.addListener('click', marker_clicked);
		markers.push(marker);
		bounds.extend(position);
		placed += 1;
	}

	function marker_clicked() {
		openSidebar(this.place, this);
	}
}

function keydown_document(event) {
	if (event.key === 'Escape') {
		closeSidebar();
	}
}

function openSidebar(place, marker) {
	activeMarker = marker || null;
	$('#sidebar-body').html(renderSidebar(place));
	$('#map-sidebar').addClass('is-open').attr('aria-hidden', 'false');
	$('#map-backdrop').prop('hidden', false);
}

function closeSidebar() {
	$('#map-sidebar').removeClass('is-open').attr('aria-hidden', 'true');
	$('#map-backdrop').prop('hidden', true);
	activeMarker = null;
}

function renderSidebar(place) {
	var html = '';
	if (place.img) {
		html += '<img class="sidebar-hero" src="' + escapeAttr(place.img) + '" alt="">';
	}
	html += '<h2 class="sidebar-title">' + escapeHtml(place.name) + '</h2>';
	html += '<div class="sidebar-stars" aria-label="' + place.stars + ' Michelin stars">';
	html += starText(place.stars);
	html += '</div>';
	if (place.cuisine) {
		html += '<p class="sidebar-meta">' + escapeHtml(place.cuisine) + '</p>';
	}
	if (place.price && place.currency) {
		html += '<p class="sidebar-meta">' + escapeHtml(priceText(place)) + '</p>';
	}
	html += '<p class="sidebar-meta">' + escapeHtml(locationText(place)) + '</p>';
	if (place.chefs && place.chefs.length) {
		html += '<p class="sidebar-meta"><strong>Chef:</strong> ' + escapeHtml(place.chefs.join(', ')) + '</p>';
	}
	if (place.href) {
		html += '<p class="sidebar-meta"><a href="' + escapeAttr(place.href) + '" target="_blank" rel="noopener">Michelin Guide</a></p>';
	}
	html += renderGallery(place.gallery || [], place.img || '');
	return html;
}

function renderGallery(gallery, heroImg) {
	var seen = {};
	var images = [];
	if (heroImg) {
		seen[heroImg] = true;
	}
	$.each(gallery, collect_image);
	if (!images.length) {
		return '';
	}
	var html = '<div class="sidebar-gallery">';
	$.each(images, each_image);
	html += '</div>';
	return html;

	function collect_image(index, item) {
		if (!item.img || seen[item.img]) {
			return;
		}
		seen[item.img] = true;
		images.push(item);
	}

	function each_image(index, item) {
		html += '<figure>';
		html += '<img src="' + escapeAttr(item.img) + '" alt="' + escapeAttr(item.cat || '') + '" loading="lazy">';
		if (item.cat) {
			html += '<figcaption>' + escapeHtml(item.cat) + '</figcaption>';
		}
		html += '</figure>';
	}
}

function starText(stars) {
	var count = Math.max(0, Math.min(3, val(stars)));
	return new Array(count + 1).join('★');
}

function priceText(place) {
	var count = Math.max(0, Math.min(5, val(place.price)));
	var symbol = place.currency || '';
	if (!symbol || !count) {
		return '';
	}
	return new Array(count + 1).join(symbol);
}

function locationText(place) {
	var parts = [];
	if (place.city) {
		parts.push(place.city);
	}
	if (place.region && place.region !== place.city) {
		parts.push(place.region);
	}
	if (place.country) {
		parts.push(place.country);
	}
	return parts.join(', ');
}

function val(n) {
	var number = Number(n);
	if (!isFinite(number)) {
		return 0;
	}
	return Math.round(number);
}

function escapeHtml(value) {
	return String(value == null ? '' : value)
		.replace(/&/g, '&amp;')
		.replace(/</g, '&lt;')
		.replace(/>/g, '&gt;')
		.replace(/"/g, '&quot;');
}

function escapeAttr(value) {
	return escapeHtml(value).replace(/'/g, '&#39;');
}

function googleMapsError() {
	$('#map').text('Google Maps could not be loaded. Check your API key.');
}

if (typeof googleMapsLoaded !== 'undefined' && googleMapsLoaded) {
	initMap();
}
