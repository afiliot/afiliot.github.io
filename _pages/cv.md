---
permalink: "/cv/"
layout: single
classes:
  - wide
  - cv-page
author_profile: true
title: "CV"
toc: false
---

<p class="cv-actions">
  <a class="btn btn--primary" href="{{ '/assets/pdfs/cv.pdf' | relative_url }}" download="Alexandre-Filiot-CV.pdf">Download PDF</a>
  <a class="btn btn--inverse" href="{{ '/assets/pdfs/cv.pdf' | relative_url }}" target="_blank" rel="noopener">Open in a new tab</a>
</p>

<object class="cv-embed" data="{{ '/assets/pdfs/cv.pdf' | relative_url }}#view=FitH" type="application/pdf" aria-label="Curriculum vitae of Alexandre Filiot">
  <p class="cv-embed__fallback">
    This browser will not display PDFs inline.
    <a href="{{ '/assets/pdfs/cv.pdf' | relative_url }}">Download the CV</a> instead.
  </p>
</object>

<p class="cv-source">
  Typeset with XeLaTeX — sources in
  <a href="https://github.com/{{ site.repository }}/tree/main/_cv">{{ site.repository }}/_cv</a>.
</p>
