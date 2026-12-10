function Header(heading)
  local source = heading.identifier:match("^(fc%d%d)%-[a-z0-9]+%-u%d+$")
  if source then
    local id = heading.identifier:upper()
    return {heading, pandoc.Para({pandoc.Link("Correspondence and evidence", "../../literature-links/" .. source .. ".html#" .. id)})}
  end
end
