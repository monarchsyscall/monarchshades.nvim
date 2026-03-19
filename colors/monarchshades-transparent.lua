for k in pairs(package.loaded) do
  if k:match(".*monarchshades.*") then
    package.loaded[k] = nil
  end
end

require("monarchshades").load("dusk-transparent")
