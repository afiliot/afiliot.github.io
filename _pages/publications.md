---
permalink: "/publications/"
layout: single
# classes: wide
author_profile: true
title: "Publications"
toc: true
toc_label: "Publications"
toc_sticky: true
---

<!--
  Entries live in _bibliography/afiliot.bib and are grouped by their `keywords`
  field (preprint / journal / conference / abstract / software / blog / media).
  Rendering, including the paper / arXiv / code / model / poster buttons, is
  handled by _layouts/bibliography.html.
  See also https://github.com/inukshuk/jekyll-scholar
-->

<!-- Preprints -->
{% capture counter_preprints %}{% bibliography_count --query @*[keywords=preprint] %}{% endcapture %}
{% if counter_preprints != "0" %}

## Preprints

  {% bibliography --query @*[keywords=preprint] %}
{% endif %}

<!-- Journal articles -->
{% capture counter_article %}{% bibliography_count --query @*[keywords=journal] %}{% endcapture %}
{% if counter_article != "0" %}

## Journal articles

  {% bibliography --query @*[keywords=journal] %}
{% endif %}

<!-- Conference papers -->
{% capture counter_inproceedings %}{% bibliography_count --query @*[keywords=conference] %}{% endcapture %}
{% if counter_inproceedings != "0" %}

## Conference papers

  {% bibliography --query @*[keywords=conference] %}
{% endif %}

<!-- Conference abstracts and posters -->
{% capture counter_abstract %}{% bibliography_count --query @*[keywords=abstract] %}{% endcapture %}
{% if counter_abstract != "0" %}

## Conference abstracts and posters

  {% bibliography --query @*[keywords=abstract] %}
{% endif %}

<!-- Open-source software and models -->
{% capture counter_software %}{% bibliography_count --query @*[keywords=software] %}{% endcapture %}
{% if counter_software != "0" %}

## Software and models

  {% bibliography --query @*[keywords=software] %}
{% endif %}

<!-- Blog posts -->
{% capture counter_blog %}{% bibliography_count --query @*[keywords=blog] %}{% endcapture %}
{% if counter_blog != "0" %}

## Blog posts

  {% bibliography --query @*[keywords=blog] %}
{% endif %}

<!-- Media coverage -->
{% capture counter_media %}{% bibliography_count --query @*[keywords=media] %}{% endcapture %}
{% if counter_media != "0" %}

## In the media

  {% bibliography --query @*[keywords=media] %}
{% endif %}

<!--
  Peer review mirrors the public record at https://orcid.org/0000-0001-7860-2245
  (ORCID lists only the reviews a publisher has deposited, so add anything else
  by hand here).
-->

## Peer review

- *Nature Communications* — reviewer, 2026

<p class="review-source">
  Verified reviews are deposited on
  <a href="https://orcid.org/0000-0001-7860-2245"><i class="ai ai-orcid" aria-hidden="true"></i> ORCID 0000-0001-7860-2245</a>.
</p>

<!-- Books -->
{% capture counter_book %}{% bibliography_count --query @book %}{% endcapture %}
{% if counter_book != "0" %}

## Books

  {% bibliography --query @book %}
{% endif %}

<!-- Thesis -->
{% capture counter_thesis %}{% bibliography_count --query @thesis %}{% endcapture %}
{% if counter_thesis != "0" %}

## Thesis

  {% bibliography --query @thesis %}
{% endif %}
