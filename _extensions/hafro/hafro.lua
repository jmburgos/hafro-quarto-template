--[[
  hafro.lua: Lua filter for the Hafró (MFRI) reveal.js template

  * Level-1 headings (# Section) become blue section-divider slides with the
    wave emblem as a watermark. Turn off per slide with {.plain}, or for the
    whole deck with `hafro-sections: false`.
  * ## Title {.inverse} gives a deep-blue slide with white text.
  * Title slide: blue background with emblem watermark (default) or
    `hafro-title: light` for a white version.
  * Logos are embedded as data URIs, so paths never break.
--]]

local DEEP = "#003b55"
local BLUE = "#0076a9"

-- Read a file shipped with the extension and return a data URI (or nil)
local function data_uri(rel)
  local path = quarto.utils.resolve_path(rel)
  local f = io.open(path, "rb")
  if not f then return nil end
  local data = f:read("a")
  f:close()
  local mime = "image/png"
  if rel:match("%.svg$") then mime = "image/svg+xml"
  elseif rel:match("%.jpe?g$") then mime = "image/jpeg" end
  return "data:" .. mime .. ";base64," .. quarto.base64.encode(data)
end

local function first_existing(list)
  for _, rel in ipairs(list) do
    local uri = data_uri(rel)
    if uri then return uri end
  end
  return nil
end

local function meta_str(meta, key, default)
  local v = meta[key]
  if v == nil then return default end
  if type(v) == "boolean" then return tostring(v) end
  return pandoc.utils.stringify(v)
end

local EMBLEM_WHITE = nil
local EMBLEM_BLUE = nil
local SECTIONS = true
local WATERMARK = true

-- Watermark settings shared by title and section slides
local function watermark_attrs(target, uri, opacity, prefix)
  prefix = prefix or ""
  target[prefix .. "background-image"] = uri
  target[prefix .. "background-size"] = "auto 135%"
  target[prefix .. "background-position"] = "122% 45%"
  target[prefix .. "background-repeat"] = "no-repeat"
  target[prefix .. "background-opacity"] = opacity
end

function Meta(meta)
  EMBLEM_WHITE = first_existing({ "img/emblem_white.svg", "img/emblem_white.png" })
  EMBLEM_BLUE = first_existing({ "img/emblem_blue.svg", "img/emblem_blue.png" })

  SECTIONS = meta_str(meta, "hafro-sections", "true") ~= "false"
  WATERMARK = meta_str(meta, "hafro-watermark", "true") ~= "false"

  local lang = meta_str(meta, "lang", "en")
  local is_icelandic = lang:match("^is") ~= nil
  local style = meta_str(meta, "hafro-title", "blue")
  local light = (style == "light")

  -- Wordmark for the title slide (white on blue, blue on light)
  local wm
  if light then
    wm = is_icelandic
      and first_existing({ "img/wordmark_blue_is.svg", "img/wordmark_blue_is.png" })
      or first_existing({ "img/wordmark_blue_en.svg", "img/wordmark_blue_en.png" })
  else
    wm = is_icelandic
      and first_existing({ "img/wordmark_white_is.svg", "img/wordmark_white_is.png" })
      or first_existing({ "img/wordmark_white_en.svg", "img/wordmark_white_en.png" })
  end
  if wm then
    meta["hafro-wordmark"] = pandoc.MetaString(wm)
  else
    -- Fallback: emblem plus typeset name
    meta["hafro-mark"] = pandoc.MetaString((light and EMBLEM_BLUE or EMBLEM_WHITE) or "")
    if is_icelandic then
      meta["hafro-name-main"] = pandoc.MetaString("Hafrannsóknastofnun")
      meta["hafro-name-sub"] = pandoc.MetaString("Rannsókna- og ráðgjafarstofnun hafs og vatna")
    else
      meta["hafro-name-main"] = pandoc.MetaString("Marine and Freshwater Research Institute")
      meta["hafro-name-sub"] = pandoc.MetaString("Hafrannsóknastofnun, Iceland")
    end
  end

  if light then
    meta["hafro-title-class"] = pandoc.MetaString("hafro-title-light")
  end

  -- Title slide background (user-supplied title-slide-attributes win)
  local tsa = meta["title-slide-attributes"] or pandoc.MetaMap({})
  local has_bg = false
  for k, _ in pairs(tsa) do
    if tostring(k):match("background") then has_bg = true end
  end
  if not has_bg then
    tsa["data-background-color"] = pandoc.MetaString(light and "#ffffff" or BLUE)
    if WATERMARK then
      local uri = light and EMBLEM_BLUE or EMBLEM_WHITE
      if uri then
        local t = {}
        watermark_attrs(t, uri, light and "0.07" or "0.09", "data-")
        for k, v in pairs(t) do tsa[k] = pandoc.MetaString(v) end
      end
    end
  end
  tsa["data-state"] = pandoc.MetaString("hafro-on-title")
  meta["title-slide-attributes"] = tsa

  return meta
end

function Header(el)
  if el.level == 1 and SECTIONS and not el.classes:includes("plain") then
    el.classes:insert("hafro-section")
    if not el.attributes["background-color"] and not el.attributes["background-image"] then
      el.attributes["background-color"] = BLUE
      if WATERMARK and EMBLEM_WHITE then
        watermark_attrs(el.attributes, EMBLEM_WHITE, "0.09")
      end
    end
    -- Optional small label above the section title: # Results {kicker="Part 2"}
    local kicker = el.attributes["kicker"]
    if kicker then
      el.attributes["kicker"] = nil
      el.content:insert(1, pandoc.Span(pandoc.Inlines(kicker), { class = "kicker" }))
    end
    return el
  end

  if el.level == 2 then
    if el.classes:includes("inverse") and not el.attributes["background-color"] then
      el.attributes["background-color"] = DEEP
    end
    local kicker = el.attributes["kicker"]
    if kicker then
      el.attributes["kicker"] = nil
      el.content:insert(1, pandoc.Span(pandoc.Inlines(kicker), { class = "kicker" }))
    end
    return el
  end
end

-- A heading inside a box (.panel) would turn the box into a <section>, which
-- reveal.js then treats as an extra slide. Turn such headings into a styled
-- title paragraph instead.
function Div(el)
  if el.classes:includes("panel") then
    el.content = el.content:walk({
      Header = function(h)
        return pandoc.Div(pandoc.Plain(h.content), { class = "panel-title" })
      end
    })
    return el
  end
end

-- Meta must run before Header so the emblem is loaded
return {
  { Meta = Meta },
  { Div = Div },
  { Header = Header },
}
