"""Create a seller-sourced CSV of Spice Jungle's individual spices and herbs."""

from __future__ import annotations

import csv
import re
import time
from datetime import UTC, datetime
from pathlib import Path
from urllib.parse import urlparse

import requests
from bs4 import BeautifulSoup


BASE_URL = "https://www.spicejungle.com"
INDEX_URL = f"{BASE_URL}/list-of-spices"
OUTPUT_PATH = Path(__file__).with_name("spice_jungle_individual_spices_origins.csv")
REQUEST_DELAY_SECONDS = 0.35
TIMEOUT_SECONDS = 30

# The alphabetical list is a mixed catalog. These terms identify products outside
# the requested individual-spice-and-herb scope.
EXCLUDED_NAME_TERMS = (
    "blend",
    "seasoning",
    "seasonings",
    "salt",
    "rub",
    "marinade",
    "masala",
    "mole",
    "curry",
    "mulling",
    "panch phoron",
    "five spice",
    "togarashi",
    "zaatar",
    "adobo",
    "pepper",
    "peppercorn",
    "chile",
    "chili",
    "tea",
    "mushroom",
    "extract",
    "flavor",
    "sugar",
    "syrup",
    "bottle",
    "vanilla paste",
    "vanilla bean paste",
    "vanilla bean sampler",
    "vanilla extract",
    "vanilla caviar",
    "vanilla bean sugar",
    "cacao",
    "cocoa",
    "coconut",
    "vinegar",
    "soy sauce",
    "smoke flavor",
    "arrowroot",
    "black fungus",
    "black garlic",
    "brtest",
    "brbrtest",
    "chipotle",
    "cinnamon apricot tisane",
    "cream of tartar",
    "fleur de sel",
    "ginger, crystallized",
    "grapefruit",
    "gumbo file",
    "habanero",
    "herbal chocolate chai",
    "herbes de provence",
    "honey",
    "lemon juice",
    "lime juice",
    "molasses",
    "paprika",
    "pickling spice",
    "porcini powder",
    "pumpkin pie spice",
    "ras el hanout",
    "raspberry",
    "sriracha",
    "strawberry",
    "tandoori",
    "tomato",
    "wasabi",
    "worcestershire",
)


def clean(value: str) -> str:
    return " ".join(value.split())


def is_individual_spice_or_herb(name: str, url: str) -> bool:
    """Apply the project's defined scope to an index entry."""
    if not name or urlparse(url).netloc != "www.spicejungle.com":
        return False
    lower_name = name.casefold()
    return not any(term in lower_name for term in EXCLUDED_NAME_TERMS)


def get_index_products(session: requests.Session) -> list[tuple[str, str]]:
    response = session.get(INDEX_URL, timeout=TIMEOUT_SECONDS)
    response.raise_for_status()
    soup = BeautifulSoup(response.text, "html.parser")

    products = {
        (clean(link.get_text(" ", strip=True)), link["href"].split("#", 1)[0])
        for link in soup.select("main a[href]")
        if link["href"].startswith(BASE_URL)
        and is_individual_spice_or_herb(
            clean(link.get_text(" ", strip=True)), link["href"]
        )
    }
    return sorted(products, key=lambda product: product[0].casefold())


def parse_product_page(html: str, url: str) -> dict[str, str]:
    soup = BeautifulSoup(html, "html.parser")
    attributes: dict[str, str] = {}
    for row in soup.select("tr"):
        cells = row.select("th, td")
        if len(cells) < 2:
            continue
        label = clean(cells[0].get_text(" ", strip=True)).rstrip(":")
        value = clean(cells[-1].get_text(" ", strip=True))
        if label:
            attributes[label.casefold()] = value

    name = clean(soup.select_one("h1").get_text(" ", strip=True)) if soup.select_one("h1") else ""
    country = attributes.get("country of origin", "")
    product_style = attributes.get("product style", "")
    return {
        "product_name": name,
        "country_of_origin": country,
        "ingredients": attributes.get("ingredients", ""),
        "product_style": product_style,
        "source_url": url,
        "status_note": "" if country else "Country of Origin not published on product page.",
    }


def main() -> None:
    checked_at = datetime.now(UTC).replace(microsecond=0).isoformat()
    session = requests.Session()
    session.headers["User-Agent"] = (
        "SpiceJungle-origin-catalog/1.0 (personal research; contact: local-user)"
    )

    products = get_index_products(session)
    rows: list[dict[str, str]] = []
    for position, (index_name, url) in enumerate(products, start=1):
        try:
            response = session.get(url, timeout=TIMEOUT_SECONDS)
            response.raise_for_status()
            row = parse_product_page(response.text, url)
            if not row["product_name"]:
                row["product_name"] = index_name
        except requests.RequestException as error:
            row = {
                "product_name": index_name,
                "country_of_origin": "",
                "ingredients": "",
                "product_style": "",
                "source_url": url,
                "status_note": f"Page could not be retrieved: {type(error).__name__}.",
            }
        row["checked_at_utc"] = checked_at
        if row["product_style"].casefold() == "blend":
            continue
        rows.append(row)
        print(f"[{position}/{len(products)}] {row['product_name']}")
        time.sleep(REQUEST_DELAY_SECONDS)

    fieldnames = (
        "product_name",
        "country_of_origin",
        "ingredients",
        "product_style",
        "source_url",
        "status_note",
        "checked_at_utc",
    )
    with OUTPUT_PATH.open("w", newline="", encoding="utf-8-sig") as output:
        writer = csv.DictWriter(output, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)

    published_origins = sum(bool(row["country_of_origin"]) for row in rows)
    print(
        f"Wrote {len(rows)} products to {OUTPUT_PATH.name}; "
        f"{published_origins} publish a country of origin."
    )


if __name__ == "__main__":
    main()
