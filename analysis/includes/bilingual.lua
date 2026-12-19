-- Marks the English text of a bilingual document: a div or span with the class "en".
-- The environment "entext" is defined in the header of the document.

function Div(div)
  if div.classes:includes("en") and FORMAT:match("latex") then
    div.content:insert(1, pandoc.RawBlock("latex", "\\begin{entext}"))
    div.content:insert(pandoc.RawBlock("latex", "\\end{entext}"))
    return div.content
  end
end

function Span(span)
  if span.classes:includes("en") and FORMAT:match("latex") then
    span.content:insert(1, pandoc.RawInline("latex", "\\textcolor{entext}{"))
    span.content:insert(pandoc.RawInline("latex", "}"))
    return span.content
  end
end
