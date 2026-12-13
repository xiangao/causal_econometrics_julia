-- Julia's MultiSVG has an HTML display method only. For print, use the
-- same Graphviz drawings and labels from the notebook's plain-text output.
function CodeBlock(block)
  local quoted = block.text:match('^MultiSVG%((".+")%)%s*$')
  if not quoted then return end
  local html = pandoc.json.decode(quoted)
  local panels = {}
  for title, svg in html:gmatch('<p [^>]*>([^<]+)</p>%s*(<svg.-</svg>)') do
    local path = "graph-" .. pandoc.utils.sha1(svg) .. ".pdf"
    local pdf = pandoc.pipe("rsvg-convert", {"--format=pdf"}, svg)
    pandoc.mediabag.insert(path, "application/pdf", pdf)
    table.insert(panels, {title = title, path = path})
  end
  assert(#panels > 0, "MultiSVG has no labeled graphs")
  local function tex(s) return pandoc.RawInline("latex", s) end
  local row = pandoc.Inlines({})
  local width = string.format("%.3f", 0.96 / #panels)
  for i, panel in ipairs(panels) do
    if i > 1 then row:insert(tex([[\hfill]])) end
    row:insert(tex([[\begin{minipage}[t]{]] .. width .. [[\linewidth}\centering\small ]]))
    row:insert(pandoc.Str(panel.title))
    row:insert(tex([[\par\smallskip]]))
    row:insert(pandoc.Image({}, panel.path, "", {width = #panels == 2 and "77%" or "98%"}))
    row:insert(tex([[\end{minipage}]]))
  end
  local note = html:match('</div><p [^>]*>([^<]+)</p>$')
  if note then
    row:insert(tex([[\par\smallskip\footnotesize ]]))
    row:insert(pandoc.Str(note))
  end
  return pandoc.Para(row)
end
