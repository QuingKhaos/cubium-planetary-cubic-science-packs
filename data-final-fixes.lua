local khaoslib_list = require("__khaoslib__.list")
local khaoslib_recipe = require("__khaoslib__.recipe")
local khaoslib_sprites = require("__khaoslib__.sprites")
local khaoslib_technology = require("__khaoslib__.technology")

local cubic_science_packs = khaoslib_recipe.find(function(recipe)
  return recipe.name:match("science%-pack%-cubic") ~= nil
end)

local exluded_science_packs = {
  -- Lignumis
  "wood",
  "steam",
  -- Nauvis
  "automation",
  "logistic",
  "military",
  "chemical",
  "production",
  "utility",
  "space",
}

for _, pack in pairs(exluded_science_packs) do
  khaoslib_list.remove(cubic_science_packs, pack .. "-science-pack-cubic")
end

for _, recipe in pairs(cubic_science_packs) do
  if khaoslib_technology.exists(recipe) then
    khaoslib_technology:load(recipe)
      :set {icons = khaoslib_sprites.replace(data.raw["technology"][recipe].icons, {
        ["__cubium__/graphics/technology/ultradense-technology.png"] = "__cubium__/graphics/technology/ultradense-technology-yellow.png",
      })}
      :commit()
  end

  khaoslib_recipe:load(recipe)
    :replace_ingredient("energized-microcube", function(ingredient)
      ingredient.name = "inverted-microcube"
      return ingredient
    end)
    :replace_result("dormant-microcube", function(result)
      result.name = "inverted-dormant-microcube"
      return result
    end)
    :replace_result("energized-shards", function(result)
      result.name = "inverted-shards"
      return result
    end)
    :set {icons = khaoslib_sprites.replace(data.raw["recipe"][recipe].icons, {
      ["__cubium__/graphics/icons/matter-cube.png"] = "__cubium__/graphics/icons/matter-cube-yellow.png",
    })}
    :commit()
end
