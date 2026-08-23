# This CV needs XeLaTeX: deedy-resume.cls loads fontspec for the Lato and
# Raleway OpenType faces, and fontspec aborts under pdflatex. Any bare
# `latexmk` in this directory therefore has to be told the engine, or it
# defaults to pdflatex and dies with:
#
#   Fatal Package fontspec Error: The fontspec package requires either
#   XeTeX or LuaTeX.
#
# Note that a `-pdf` flag on the command line overrides $pdf_mode, so editor
# integrations that pass it need configuring separately (see ../.vscode/).

$pdf_mode = 5;          # 5 = xelatex (via xdvipdfmx)

# Keep intermediates out of the source directory, matching the Makefile.
$out_dir = '.build';
$aux_dir = '.build';

$xelatex = 'xelatex -interaction=nonstopmode -halt-on-error -synctex=1 %O %S';

# Belt and braces: a `-pdf` flag on the command line forces $pdf_mode = 1, which
# would call pdflatex and hit the fontspec error again. Point that mode at
# xelatex too (it writes PDF directly), so *any* latexmk invocation works.
$pdflatex = 'xelatex -interaction=nonstopmode -halt-on-error -synctex=1 %O %S';

# The shared headshot must be downsampled into .build/ before building; without
# it the full-resolution original is picked up from ../assets/images/ and the
# PDF balloons from ~100 kB to ~2 MB. The Makefile owns that step, so invoke it
# here too -- this keeps a bare `latexmk` honest, not just `make`.
system('make -s .build/bio_photo.jpeg');
