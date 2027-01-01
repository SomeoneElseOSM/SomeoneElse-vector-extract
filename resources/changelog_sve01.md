# Changes made to the [SVE01 schema](https://github.com/SomeoneElseOSM/SomeoneElse-vector-extract/blob/main/resources/README_sve01.md).  
See also the [changelog](https://github.com/SomeoneElseOSM/SomeoneElse-vector-extract/blob/main/changelog.md) for the scripts here.

## As yet unreleased
Extract `building!=no; historic=yes; name` as historic.
Extract `historic=creamery` as nonspecific historical item.
Removed `amenity=register_office`; no longer in the data.
Removed `natural=plants`; no longer in the data.
Extract `building!=no; historic=school; name` as historic.
Detect `abandoned:military` as `disused:military`.
Detect `historic=water_well` as `historic=well`.
Treat `traffic_signals:sound=walk` as a synonym for `yes`.
Treat `embankment=both_sides`, `embankment=two_sided` and `embankment=right` as a synonym for `yes`.
The unsigned name and ref handling now changes "name:cy", "name:en", "name:ga" and "name:gd", not just "name".
If both "name" and "noname=yes" are set assuming that it means that the name is not signed.
Treat `craft=welder` like other crafts that are handled as "at least a company office".
Treat `craft=coffee_roaster` like other single-food shops.

## 30/12/2026
More `man_made=kiln` with a `historic` tag are now detected as historic kilns.
More `man_made=mine` etc. with a `historic` tag are now detected as historic mineshafts.
Detect more historic windmills and watermills as such.

## 08/12/2026
`barrier` checked when looking at more "potential crossing things".  The data is invalid; likely not a crossing.
Remove `highway` tag from bus stations to avoid them just being processed as bus stops.
Remove any `amenity` tags from bus stops to avoid them being processed as something else
Don't treat `crossing:signals=separate` as a negative value.  It is not intended as such, and UK/IE usage where it was used as such as been removed.
Suppress some more silly very long walking relation names.
Suppress public footpaths and bridleways etc. mapped as walking routes.
Extract "lit=yes" for highways in the transportation layer so that a map style svwd13 can show which roads are lit.

## 04/12/2026
Following the "approval" of https://wiki.openstreetmap.org/wiki/Proposal:Highway_crossing_cleanup , try and detect crossings where highway=crossing is not used.
The requires checking against `barrier` as "odd" values are sometimes added to `barrier=kerb` nodes.

## 21/11/2026
`crossing:signed` is yet another "random" value that can influence whether something that might be a crossing in OSM actually is.

## 16/11/2026
If NaPTAN "hail and ride" stops have been imported without `highway` tags, show as other HAR stops (based on the `physically_present` tag).
Detect some more "actual crossings" based on e.g. `tactile_paving` or `traffic_calming`.
Suppress some more silly very long walking relation names.
Pubs that have realtime departures boards are extracted with a `realtime_departures_board=true` value, so that maps (such as https://map.atownsend.org.uk/vector/index_svwd10.html ) can display them.

## 10/11/2026
Suppress some more silly very long walking relation names.
Treat NaPTAN "hail and ride" stops as "pole not present" ones.  If a CUS or HAR stop is `physically_present`, show it as such.

## 05/11/2026
Farm shops no longer need to be unnamed to count as "vending machines" - just either named produce or self service (but not take e.g. credit cards).
Also, `self_service=only` is yet another way of hiding farm shops in plain sight.
Fixed a bug whereby some crossings were missed because some crossing types weren't included in node_keys.

## 29/10/2026
Extract non-derelict linear canals from vector zoom 10, not 11.  Canal water areas are still extracted based on way_area.
Treat `amenity=playing_field`, `leisure=pitch_area` and `leisure=pitch_surface` as `leisure=recreation_ground`.
Use benches, bins and shelters to detect that disused bus stops are physically present.

## 22/10/2026
Show `leisure=pitch_area` as `landuse=recreation_ground`.
Wide covered roads are treated as tunnels in both raster and vector.  Previously raster only treated covered as tunnel.
Treat "was:highway" as "disused:highway", "was:leisure" as "disused:leisure", "was:public_transport" as "disused:public_transport".
Detect benches that are not mapped as `amenity=bench` or as some other feature.
Remove `tourism=attraction` from what are basically tourist bus stops.
Detect bleed control kits mapped as first aid kits.
Extract tidal water as a separate value.

## 11/10/2026
Detect `sac_scale=tidal` as a long ford.
Detect `recycling_type=reverse_vending_machine as a reverse vending machine.
Detect `embankment=dyke`, `embankment=levee`, `embankment=both` `embankment=left` as a standalone or other (highway-carrying) embankment.
The language fallback for Welsh is now "whatever the default language for the location would be" rather than GA or GD.  See comments at https://www.openstreetmap.org/changeset/169884727 .
Removed `amenity=minicab`; no longer in the data.
Detect public cycleways on list of streets as "public"
Detect `designation=public_coast_path` as public footpath.
Detect `grassland=bracken` as scrub.

## 25/09/2026
Add more soft `surface` values which cause `unclassified`, `residential` and `service` roads to be handled differently.
Removed `amenity=preschool`; no longer in the data.  
No need to separately check `building=preschool`.
Detect bingo, as it has been tagfiddled to gambling, to show as leisure not bookmakers.

## 10/09/2026
Detect radomes which are mapped as buildings rather than `man_made`.
Where something is mapped as a `place=island` or `place=islet` and some other tag (e.g. `landuse`); remove the `place` tag.

## 29/08/2026
Removed `departures_board=paper timetable`; no longer in the data.
Treat `historic=archaeological_site; archaeological_site=water_well` as `historic=well`.
Fixed bug whereby farm shop produce types weren't appearing as bracketed names.

## 16/08/2026
Removed `wheelchair=unisex`; no longer in the data.

## 06/08/2026
Where something is tagged as `amenity=pub` (and some others) and `shop=alcohol` (and some others), remove the shop tag.
Removed `shop=piercings`; no longer in the data.
Removed `archaeological_site=abandoned_mine_workings`; no longer in the data.

## 23/07/2026
Extract chairs as benches.
Detect zebra crossings.
Extract `amenity=kitchen`.
Use `seamark:name` in place of `name` if the former set and the latter not.
Extract `man_made=offshore_platform` and `seamark:type` as generic industrial.  If not already a building, area ones are treated as "almost a building".
Handle `shop=chiropractor` like `amenity=chiropractor`.
Handle `amenity=health_post` like `amenity=clinic` unless an "alternative" `healthcare` tag is set.
Extract `amenity=help_point` et. al.

## 12/07/2026
Treat `network=lcn;lwn` and `lcn;lwn;lhn` like `network=lwn;lcn`.
Banks with atms are extracted as an amenity starting "bankatm", with e.g. "_y" appended for wheelchair access.

## 04/07/2026
Extract `man_made=surveillance` as a unique value.
Extract `amenity=marketplace` and `amenity=food_court` as unique values.
Fixed bug whereby way `amenity=taxi` and taxi offices didn't have a centroid extracted.
Removed `wheelchair=limited, notice required`; no longer in the data.

## 28/06/2026
Bus guideways are now extracted as different values from busways, and as "highway" not "railway".

## 20/06/2026
Don't add `building=yes` to historic chapels etc. if they don't already have it.
Detect memorial benches even if they do not have the `historic` tag.  Use `inscription` if `name` is unset.  Suppress `name` (or `inscription`) if longer than 28 UTF8 characters.

## 14/06/2026
Removed `vending=parcel_mail_in;parcel_pickup`; no longer in the data.
Music venues that have some sort of music venue main tag (`amenity`, `leisure` and also `attraction`) are handled as such, not as pubs, bars or nightclubs.  This does not include e.g. pubs with `live_music=yes`.
Extract `amenity=binoculars` (free and pay).  
Extract `sport=archery` with a unique value.
Minor changes to nature reserve detection.
Handle `amenity=animal_breeding` as a nonspecific office.

## 04/06/2026
Don't add "unnamedcommercial" to theme parks.
Do add a land2 value for zoo enclosures - often grass, wood, etc.
If `highway_authority_ref:signed=yes` is set, treat it as a `ref` not an `official_ref`.
Extract `shop=ticket` as a unique value.
Various historic cemetery tags are now processed and historic cemeteries are now extracted with a unique value.

## 25/05/2026
Handle `man_made=water_pump` as `historic=water_pump`.
Extract playground balance beams and playhouses.
Removed `healthcare=physiotherapy`; no longer in the data.
Show playground climbing walls as climbing frames.

## 17/05/2026
Suppress historic routes from appearing.  Previously that would have been included if they had an appropriate "network" tag.  Only one is currently affected, "St Bernard's Way" https://www.openstreetmap.org/relation/19918287 , which appears to have been created by a holiday company and is apparently all unsigned.

## 15/05/2026
Extract "good surface" narrow and wide public footpaths differently so that a different rendering style can be used (`footwaynarrow` and `footwaywide` in the schema).
Extract "good surface" narrow and wide public bridlways differently so that a different rendering style can be used (`bridlewaynarrow` and `bridlewaywide` in the schema).
Extract "good surface" narrow and wide restricted byways differently so that a different rendering style can be used (`rbynarrow` and `rbywide` in the schema).
Extract "good surface" narrow and wide byways open to all traffic differently so that a different rendering style can be used (`boatnarrow` and `boatwide` in the schema).
Extract "good surface" narrow and wide unclassified county roads open to all traffic differently so that a different rendering style can be used (`ucrnarrow` and `ucrwide` in the schema).

## 09/05/2026
Regular railway stations (`railway=station`) are still extracted as such, but those with `station=subway` are now extracted as `railway=tubestation`.  
Detect historic kilns that are mapped as `man_made` with `disused=yes` and `disused:man_made`.
Detect historic towers that are mapped as `man_made` with `disused=yes` and `disused:man_made`.
Detect historic dovecotes that are mapped as `man_made` with `disused=yes` and `disused:man_made`.
Detect chimneys that are mapped as `disused:man_made`.
Handle `landuse=pit` as `landuse=quarry`.
Detect former military that are mapped as `disused=yes` as `brownfield` if appropriate.
Detect former plant nurseries that are mapped as with `disused=yes` as `vacant` rather than `garden_centre`.
Fix bug where waterway names were incorrectly reread from the OSM version rather the processed version.

## 26/04/2026
Fix bug where some circular dams were incorrectly detected as areas.
Extract "good surface" wide paths differently so that a different rendering style can be used.
Extract railway stations from zoom 7

## 24/04/2026
If a cafe or a restaurant has no seating, it is probably fast_food.
Removed `cycleway:left=separate track`; no longer in the data.
Extract "good surface" narrow paths differently so that a different rendering style can be used.

## 17/04/2026
Treat `war_memorial=yes` as a war_memorial if no other type fits.
Treat `memorial=tablet` like `memorial=plate`.
Detect `memorial=cairn` and handle as a special type of memorial.
Treat `memorial=stele` like `memorial=stone`.
Treat `memorial=column` like `memorial=obelisk`.
Added some more `disused:amenity` to the "ignore" list.
Detect `traffic_signals:sound` and `traffic_signals:vibration`.
Treat `area:highway=steps` similarly to `area:highway=traffic_island`.  It's mapped to kerb so that a renderer can put a small black line around it.
Raster has always had `railway=rail` sidings and yards as less prominent than other `railway=rail`.  
This has now been applied to vector (as `railway=railminor` in the schema).
`railway:traffic_mode=freight` is also treated as `railminor`.

## 11/04/2026
Buildings are now written to low-zoom layers only if large enough.  The largest ones are written to z11 (as before), more to z12 and z13 and all to z14.

## 10/04/2026
Handle `school=art` as `office=yes`.
If both `place` and `tourism` are set, pick the most appropriate one to keep.
A key-pad indicates a locked gate.
Signalised crossings are now written through as a distinct value, to allow renderers to differentiate.
Towers that are also historic fortifications or ruins are now shown as the latter.

## 01/04/2026
Handle `abandoned:railway=narrow_gauge` as `railway=abandoned`.
Handle `abandoned:railway=halt` `disused:railway=halt` and `historic:railway=halt` as `disused:railway=station`.
A bugfix to the shared lua to fix long name truncation of UTF-8 names requires lua 5.3, so "sudo apt install lua5.3 liblua5.3-dev ".

## 28/03/2026
Handle `tower:type=clock_tower` as an alias for `tower:type=clock`.
Handle `tower:type=pagoda` in the same way as `tower:type=spire`.
Handle `tower:type=monument` in the same way as `historic=monument`.
Handle `tower:type=climbing` in the same way as other artificial sport climbing things.
Handle `tower:type=intake` in the same way as ventilation shafts.
Handle `tower:type=training` in the same way as `tower:type=firefighter_training`.
Handle `tower:type=air_traffic_control` in the same way as `tower:type=aircraft_control`.
Handle `tower:type=folly` in the same way as `historic=folly`.
Handle `departures_board=yes;delay;realtime;timetable` as `realtime`.
Handle `farmland=rough_pasture` as `pasture`.
Handle `landuse=meadow that is also `farmland=arable` as mid way between.`

## 21/03/2026
Removed `meadow=agriculture`; no longer in the data.
Removed `wheelchair=number of rooms`; no longer in the data.

## 12/03/2026
Don't show `place=locality` that are `boundary=historic`.
Suppress silly very long walking relation names on John Muir Way.
Detect ghost bikes and handle as a special type of memorial.
Handle named airstrips as aerodromes.
Handle `aeroway=tower` as aircraft control towers.
Handle `barrier=floating_barrier` and `barrier=floating_boom` as `waterway=floating_barrier`.
Fixed bug https://github.com/SomeoneElseOSM/openstreetmap-carto-AJT/issues/8 where `leisure=horse_riding` were no longer shown as `landuse=unnamedcommercial` if not grass.

## 06/03/2026
Removed `shop=pound`; no longer in the data.

## 20/02/2026
Detect rocks that have `seamark` but not `natural` tags.
Detect slipways that have `seamark` but not `leisure` tags.
Detect cranes that have `seamark` but not `man_made` tags.
Detect taps that have `seamark` but not `man_made` tags.
Detect toilets that have `seamark` but not `amenity` tags.
Detect fuel that has `seamark` but not `amenity` tags.
Detect platforms that have `seamark` but not `building` tags.
Detect linear barriers that have `seamark` but not other tags.
Detect `ford=boat` as a ford.

## 15/02/2026
Handle `amenity=dressing_room`.
Handle `amenity=reception_desk`.
Handle `amenity=payment_terminal`.
Added `amenity=prep_school` to list of nonspecific shops.
Fixed bug whereby `oneway=no` was missed when deciding if a road was one way or not.
Handle `intermittent=dry` as intermittent.
Use `motorcar` on BOATs in the same way as `motor_vehicle` to check for TROs.
Detect wrecks that have `seamark` but not `historic` tags.

## 09/02/2026
Include some `route=horse` along with `network=nhn` etc. to show horse routes.
Detect wet meadows that are tagged as `meadow=wet_meadow`.
Treat `meadow=mown` like `meadow=hay`.
Handle more `sidewalk:both`, `sidewalk:left` and `sidewalk:right` values that indicate a sidewalk.
Added `amenity=language_school` to list of nonspecific shops.

## 30/01/2026
Handle `office=property_management` in a similar way to other property offices.
Handle various commercial and noncommercial offices as generic offices.

## 27/01/2026
Include some `cycleway:left` values in deciding when there is a `sidewalk`.
Handle `emergency=bleed_control_kit` in a similar way to `defibrillator`, but with a unique value.
Handle `emergency=emergency_ward_entrance` in a similar way to `entrance=main`.
Handle `emergency=water_tank` in a similar way to `man_made=water_tank`.
Handle `emergency=throw_bag` in a similar way to `life_ring`, but with a unique value.

## 18/01/2026
On bus stops use a smarter combination of `name`, `ref`, `local_ref` and `naptan:Indicator`.  Avoid duplication.

## 17/01/2025
Use `flashing_lights` as part of the check to detect non-crossings.
Add more `crosssing` values to "is it or is it not a crossing" logic.
Handle a couple more `support` values for clocks.
Tiger crossings do not imply traffic signals.
Detect more TROs on BOATs.

## 10/01/2026
Removed `amenity=funeral`; no longer in the data.
Handle `historic:railway=station_site` as a nonspecific historic item.
Handle `lamp_type=gas` as a synonym for `gaslight`.
Detect more synonyms for "free".
Detect more synonyms of `cycleway=sidewalk`.
Also detect church towers mapped with `building:part=tower`
Detect more small canal channels.
Detect more cuisine synonyms.

## 09/01/2026
Piers that are mapped as nodes are extracted into `land1` as `pointpier`.
Handle more 'wheelchair' values that map to 'yes', 'limited' or 'no'.
Handle more synonyms for `opening_hours=closed`.
Handle more `fence_type` synonyms for `wall`.
Handle more old names for disused pubs.
Write both point and area for bicycle rental etc.
Treat `water=tidal` the same as `tidal=yes`.
Handle a couple of extra uncomputable widths of narrow tertiary roads

## 31/12/2025
Removed `shop=yes;jewelry`; no longer in the data.
Treat `boundary=fence` as a synonym for `barrier=fence`.
Treat `hazard=flooding` as a synonym for `flood_prone=yes`.
Treat `hazard=open_mineshaft`, `mineshaft` and `pit` as synonyms for `landuse=military`.
Treat `hazard=contamination` as a synonym for `landuse=military`.
Treat `hazard=archery_range` as a synonym for `landuse=military`.
Treat `hazard=sink_holes` and `wreck` as synonyms for `landuse=military`.
Detect more hogweed.
Detect vent shafts mapped as mineshafts.
Detect more SSSIs.

## 30/12/2025
Treat `archaeological_site=mineral_extraction` as `historic=quarry`, along with a couple of synonyms.
Extract historic enclosures and hut circles.
Treat `archaeological_site=monastery` as `historic=monastery`.
Added `office=charity` to the list of tag values that can support a Shopmobility `name` match and removed `building`, to avoid problems with disused ones.
Lots of brochs are mapped as `archaeological_site` rather than as a type of fortification.
Detect lime kilns that are tagged as archaeological sites.
Don't show "archaeological_site=ridge_and_furrow"
Detect roman forts that are tagged as archaeological sites as fortifications.

## 21/12/2025
Handle linear `barrier=water_gate`, `barrier=rope` and `barrier=tyres` as `fence`.
Handle point `barrier=log` and `barrier=tree` as `bollard`.
Handle `barrier=sliding_gate` as `gate`.
Handle `amenity=student_accommodation` as `office`.
Added `amenity=smoking_area`.
Handle `amenity=money_transfer` as `shop`.

## 14/12/2025
Handle `traffic_calming=none` as `no`.
Treat `tunnel=pipe` and `underpass` as tunnels.
Treat `cycleway:both=separate` as "has something like a sidewalk".
Handle `sport=gaelic_football` like `gaelic_games`.

## 07/12/2025
Added support for a couple of 3d printing shops as nonspecific shops.
Handle `shop=saddlery` as nonspecific offices.
Added `vape` as another synonym for `shop=e-cigarette`.
Handle `shop=mobile_industrial_equipment` as nonspecific offices.
Handle `shop=pasta` as fast food that serves pizza or italian food.
Handle `shop=popup` as nonspecific shops.
Handle `shop=joiners` as nonspecific offices.
Handle `golf=water_hazard` and `golf=lateral_water_hazard` as water.
Handle `golf=clubhouse` as leisure facilities.
Add `log_bridge` to list of bridges processed.
Use `name` as `addr:name` on a number of `railway` features
Fixed bug where some historic railway features were not procesed.
All railway signal boxes are actually buildings.
Handle `railway=gantry` as `man_made=gantry`.
Handle `railway=water_tower` as `man_made=water_tower`.
Handle `railway=escape_shaft` as `man_made=shaft`.
Handle `railway=air_shaft` as yet another ventilation shaft synonym.
Use `leaf_cycle` as a proxy for `leaf_type`.
Handle `entrance=gate` as a synonym for `barrier=gate`.
Handle `traffic_calming=none` as `no`.

## 04/12/2025
Append `maxheight` to height restrictors.
Show a few more vending machine labels.
Show historic mineshafts tagged with `historic=yes; type=mine_shaft`.
Show `type=broad_leaf` as `leaf_type=broadleaved`.
Treat `footway=crossing` as `footway=sidewalk` when suppressing name.
Treat `shop=fan` as `shop=clothes` (as mainly replica kits).
Treat `shop=country_store` etc. as `shop=pet_food` (a better match than the previous `furniture`).
Treat `shop=cleaning_supplies` as a nonspecific shop.
Removed `shop=hats`; no longer in the data.

## 29/11/2025
Extract `amenity=weighbridge`.
Added icon for `amenity=boat_storage`.
Handle more restricted `access` values (`employees`, etc.)
Handle `foot=customers` and `foot=destination` as `access=destination`.
Handle `foot=permit` and others as `access=private`.
Handle `waterway=turning_point` (canal winding holes).
Handle `waterway=pressurised` as `man_made=pipeline`.
Handle `waterway=junction`.
Handle `leisure=bathing_place` as `place=locality`.
Handle `leisure=paddling_pool` as water.
Handle `designation=adopted_footway` as public footpaths.

## 23/11/2025
Extract `landuse=institutional`, `landuse=service` and `landuse=utility` as `landuse=commercial`.
Extract `barrier=height_restrictor`.
Extract point `barrier=planter` as bollards, lines as walls, areas walls around grass.
Extract `barrier=handrail`.
Extract `amenity=loading_dock`.

## 21/11/2025
Extract fill and name of theme parks at varying zoom levels depending on size.
Extract `area:highway=service` as service areas.
Extract `natural=clearing` as `man_made=pier` (essentially, "ground").

## 08/11/2025
Handle more synonyms for `level_crossing`.

## 04/11/2025
Rewrote the "highway crossing" logic to be more tolerant of the bizarre tag combinations that now circulate in OSM.  The raster and vector rendering code expects `highway=crossing` or `highway=traffic_signals`.  The new code detects various semicolon combinations, and then (for something that isn't already some other sort of `highway`, `railway` or `disused`, checks a few other keys for known good values.  It then sets appropriate ones to `traffic_signals` and of the ones left checks for key/value combinations that indicate a _real_ crossing rather than an "informal way to cross a road with no infrastructure".

## 31/10/2025
Made the maxzoom associated with `tourism=attraction` depend on `way_area`.
Made the maxzoom associated with `military=barracks` depend on `way_area`.
Extract outdoor seating areas.
Extract manholes at high zoom levels.
Treat `man_made=shooting_butt` as grouse butts.
Treat `man_made=dovecote` as either historic or non-historic dovecotes.
Treat `man_made=shaft` as manholes.
Extract `highway=ladder` ways as `steps`.
Treat objects tagged with `crossing` and some other tag with a semicolon as something appropriate.
Treat `highway=wheelwash` as footwear decontamination.
Treat bus stops with semicolons in as bus stops.

## 18/10/2025
Ensure all named things have something in name:cy, name:en, name:ga and name:gd

## 14/10/2025
Handle `amenity=security_control` as a barrier.
Don't extract underground (`level=-1`) swimming pools.

## 09/10/2025
Extract sanitary dump stations with a unique value.
Handle `waterway=floodgate` as `waterway=sluice_gate`.
Handle `waterway=construction` as `waterway=derelict_canal`, as many are.
Extract `man_made=charging_point` with a unique value, analagous to `fuel_pump`.
Suppress silly very long walking relation names.
Handle "penguin" artwork separately to allow a different icon to be shown.

## 02/10/2025
Use "(hydro)" as a name for unnamed hydro power.
Fixed a bug where weather stations weren't processed even if they didn't have a weather radar tower, which is handled elsewhere.
Show "junction=yes" nodes with a name and no other highway tags.
Fixed a bug where "ruins:building" was missing from vector node keys, resulting in objects with only that tag being omitted. 
Added "ruined:building" to list of tags treated as "not quite a building".
Extract parking spaces separately so that they can avoid being shown at low zooms.
Extract satellite dishes with a unique value.
Extract `man_made=fuel_pump` with a unique value.
Extract node `waterway=fish_pass` as `waterway=weir` so that it can get processed as a node waterway feature.
Extract way `waterway=fish_pass` as either `natural=water` (if a closed way) or `waterway=drain` (if not) so that it can get processed as an polygon or line waterway feature.

## 24/09/2025
Removed `information=wildlife`; no longer in OSM data.
Added some missing `disused` keys to "node_keys".

## 20/09/2025
Added support for various wind monitoring stations, and also water quality.

## 16/09/2025
Removed `office=office`; no longer in OSM data.
Treat "`natural=water`; `basin=detention`" etc. as intermittent.

## 13/09/2025
Detect slurry tanks, basins and pits, and also sewage works clarifiers.
Handle `man_made=planter`.
Detect `man_made` and `historic` mine adits.
Handle `man_made=courtyard` and `man_made=quay` as a locality.
Handle `man_made=beehive`.

## Vector 11/09/2025, raster 13/09/2025
Detect dry-stone walls mapped via `fence_type`.
Removed `shop=tanning`; no longed in OSM data.
Don't show a landuse fill for unnamed tourist attractions.  There will surely be something else that carries the name, and that will likely have a more appropriate OSM tag.

## 06/09/2025
Removed `covered=covered`; no longed in OSM data.
Removed `shop=department`; no longed in OSM data.

## 31/08/2025
Treat `natural=fen` as `place=locality` (most already have that tag set).
Treat Don't set `place=locality` if any otherwise handled `natural` tag is set.
If a `place=locality` is a `townland` or `subtownland` and a point, remove it, because there will probably be a duplicate area.
Removed `information=sitemap`.  No longer in the data.

## 30/08/2025
Extract fill and name display for various leisure features (such as golf courses) at different zooms, allowing the styling code to be simpler.
Detect "non-crossings" added by StreetComplete and remove them.
Reduce the threshold for "large masts" from 300m down to 150m high.

## 22/08/2025
Removed `sidewalk:left=segregated`.  No longer in the data.
Handle `natural=blockfield` in the same way as `scree`.
Removed `leisure=dojo`.  No longer in the data.

## 20/08/2025
Show clocks that are neither pedestal clocks nor clock towers.
Handle "eco" versions of doityourself, gift, beauty, pet, and discount shops.

## 17/08/2025
Show some more clock towers.

## 16/08/2025
Ensure that conditions that might clear `disused:amenity` are processed before `disused:amenity` itself is processed.
Process contradictory `healthcare` values better - `amenity` or `disused:amenity` etc. now take precedence.
Fix some bugs in the shared lua that could potentially result in blank values being missed in comparisons.

## 10/08/2025
Treat `leisure=bike_park` as `landuse=recreation_ground`.

## 06/08/2025
Ensure that bus stops that have also been tagged as platforms are correctly treated as bus stops.
Node bus platforms are all mistagged bus stops.
Changed "parking=e-scooter" to "parking=e_scooter" following a change to all the values in OSM.
Linear and area `highway=emergency_bay` are now both treated appropriately.
Detect removed crossings.

## 01/08/2025
Re-added `shop=amusement` as a synonym for `amusements`.
Treat `place=island` nodes as `place=locality`.

## 21/07/2025
Treat `natural=cliff`, `natural=ridge` and `natural=arch` nodes as a geographic place like `cape`, `peninsula` etc. - all treated like `place=locality`.
Treat linear `natural=strait` and `natural=mountain_range` as a linear `natural=valley`.
Treat linear `natural=gully` as a linear `natural=valley` - a linear name is shown.  Node and area `natural=gully` are treated as `place=locality`.
Treat linear `place=locality` as a linear `natural=valley` - a linear name is shown.  
Extract `tunnel` as a boolean on `natural=water` areas.
Treat area `highway=raceway` as area `leisure=track`.

## 13/07/2025
Treat `place=ocean` as `place=sea`.
Extract `place=sea` based on the size of the feature.
If a `place=sea` is a node but has `sqkm` set, use that to set minzoom.
Treat `natural=isthmus`, `natural=pass`, `natural=creek`, `natural=fishing_bank`, `natural=inlet`, `natural=land`, `natural=hillside` and `natural=cirque` as a geographic place like `cape`, `peninsula` etc. - all treated like `place=locality`.

## 12/07/2025
Treat `natural=moor`, `natural=strait`, `natural=mountain_range` and `natural=landform` as a geographic place like `cape`, `peninsula` etc. - all treated like `place=locality`.
Remove brands with semicolons in them as it's likely "brands sold here" not "brands of here".
Use `sqkm` on localities to generate a pseudo-way_area, as a proof of concept solution to problems such as https://community.openstreetmap.org/t/looking-for-the-pacific-ocean/128699 .
Treat `natural=shake_hole` et al as synonyms for `sinkhole`.
Treat `place=region` as `place=locality` if it's not some sort of boundary.

## 09/07/2025
Extract way and relation `place=locality` at the same zoom levels as `place=island`.  This includes things like large peninsulas.
Node `place=locality` are extracted at zoom 14 (one zoom level higher than e.g. `hamlet`).

## 06/07/2025
Extract cafes with `cuisine=bubble_tea` and `cuisine=indian` separately and e.g. `fish_and_chips` as restaurants.
Process various crossing tags to decide if a crossing should be extracted.
Removed `LPG=yes`.  No longer in the data.
Include galleries with artworks in former telephone box uses.
Extract noncommercial art galleries with a unique value.
Handle more semicolon values.  Apart from some special cases, shops with semicolon values just use the first part.
Change squiggly brackets at the start of appended bridge refs to round brackets.
Detect Core Paths in Scotland which only have "Core Path..." set in the `ref`.

## 03/07/2025
Extract `wheelchair` info for `amenity=fast_food` with `cuisine=kebab`, `cuisine=mexican` and synonyms.
Extract `wheelchair` info for `amenity=restaurant` with `cuisine=british`, `cuisine=regional`, `cuisine=mexican`, `cuisine=seafood` and synonyms.

## 23/06/2025
Extract `wheelchair` info for `amenity=restaurant` with no `cuisine`, `cuisine=indian`, `cuisine=chinese`, `cuisine=italian`, `cuisine=fish_and_chips`, `cuisine=burger`, `cuisine=coffee_shop`, `cuisine=sandwich`, `cuisine=chicken`, `cuisine=kebab` and `cuisine=french` and synonyms.

## 19/06/2025
Fix bug where `frozen_yogurt` was assigned incorrectly to both `dessert` and `ice_cream`.
Trim cuisine values before the first semicolon, so that more semicolon combination combinations are handled.
Extract `wheelchair` info for `amenity=fast_food` with no `cuisine` and `cuisine=fish_and_chips`, `chinese`, `pizza`, `sandwich`, `burger`, `chicken`, `indian`.
Removed `barrier=hand_rail_fence`.  No longer in the data.

## 09/06/2025
Fix a bug in the way that the "munro" tag was handled in Scotland (to assume prominence where none is given in the data).

## 08/06/2025
Extract ice cream restaurants as a separate `amenity` so that a unique icon can be used.
Extract Caribbean, Lebanese, dessert, Spanish and African fast food and restaurants as a separate `amenity` so that a unique icon can be used.
Extract donut fast food places as a separate `amenity` so that a unique icon can be used.

## 07/06/2025
Extract British fast food and Regional, Mexican, Greek, French and seafood fast food and restaurants as a separate `amenity` so that a unique icon can be used.
Extract `accomodation` (a misspelling of `accommodation`).
Ensure that all restaurants with a non-no `accommodation` values are treated as having accommodation.

## 04/06/2025
Extract Indian, Chinese, Italian, Fish and Chips, Burger, Coffee Shop, Sandwich, Chicken, Kebab and British resturants as a separate `amenity` so that a unique icon can be used.

## 01/06/2025
Extract Indian resturants as a separate `amenity` so that a unique icon can be used.

## 31/05/2025
Use the `restaurant` tag on a pub to tell that it serves food.

## 27/05/2025
Use a characteristic icon for `golf=pin` rather than  generic leisure one.

## 26/05/2025
Removed `shop=clothing`.  No longer in the data
Handle `military=range_marker` as something that can be displayed as military-coloured marker posts.
Handle military information boards as military signs.
Round `ele` values on the features where it is shown (peaks, cairns, etc.).
Use the `diameter_crown` value to write a `crown` attribute for large trees of "10m", "20m", "30m".
Treat `information=information_office` as `information=office`.
Treat various other `information` values as either new (stele, artwork) or existing.

## 25/05/2025
Revisit `basin` values to decide which are wet all the time and which merely `flood_prone`.  `intermittent` is still considered.

## 23/05/2025
Treat `amenity=fast_food; cuisine==frozen_yogurt` as `cuisine=ice_cream`.
Treat `amenity=fast_food; cuisine==filipino` as `cuisine=chinese`.
Treat `amenity=fast_food; cuisine==friture` as `cuisine=fish_and_chips`.
Extract linear rivers at vector zoom 10.

## 11/05/2025
Treat `access=emergency` and `services=emergency_access` as "no access".
Fix bug where memorial benches were not shown as such.
Removed `shop=e-cigarette;confectionery;cbd`.  No longer in the data.
Fix bug where `display` was never obtained so sundials were never detected.

## 09/05/2025
Removed `power=sub_station` and `amenity=escape_game`.  No longer in the data.
Extract PROW fingerposts as a different value.

## 02/05/2025
Add `disused:amenity` to the list of generic keys so that unnamed former pubs are shown as such.
Add more "nature reserve designations".
Fix bug whereby some "nature reserve designations" were not shown correctly on vector.

## 30/04/2025
Handle shooting grounds better - show both the danger hatching and the pitch.

## 26/04/2025
If something is both a road and tram, show both.

## 22/04/2025
Make displayed name of a Teesdale Way alt route more sensible.
Check `railway` before processing `railway:preserved=yes` so that only preserved rails are handled as such.

## 20/04/2025
Show more "not quite buildings" as such, including `construction`.
Don't show "not buildings" as such, including `demolished`.
Don't show underground buildings as buildings.
Close loophole that allowed some closed linear hedges to incorrectly appear as areas.

## 17/04/2025
Check `shoulder:both`, `shoulder:left`, and `shoulder:right` along with `shoulder`.
Check `expressway` and `motorroad` along with `shoulder` etc.

## 14/04/2025
Changed the pub floor logic to only look at the first entry in semicolon-separated list.  Added "glued gravel" as a noncarpeted floor material.
The first pre-semicolon value for "sport" is now used, which has a minor impact on combinations such as "multi;soccer;basketball" which previously used the first non-multi value.
If a `wetland` is mapped without `natural`, and without any other obvious key, assume `natural=wetland`.

## 12/04/2025
Expand "silly name processing" to also handle silly names on relations that a node is part of, which are available for display with the node as e.g. "nwnrelationlist".

## 11/04/2025
Removed `sport=baseball;american_football;ice_hockey;basketball`.  No longer in the data.

## 30/03/2025
Removed `information=leaflet_board`.  No longer in the data.

## 28/03/2025
Consolidate more RWN section names.
Removed `gate=kissing`.  No longer in the data.
Append "£" to toll roads and paths as if it was an official ref.
Extract the `website` along with the `name` on `amenity=charging_station`.

## 26/03/2025
Suppress `substance=gas_topology`.  Not really a pipeline.
Extract `highway=toll_gantry` as `barrier=toll_gantry`.

## 23/03/2025
Extract `highway=elevator` nodes and ways, with a name if present.

## 22/03/2025
Removed `landmark=obelisk`.  No longer in the data.
Use `animal=yes` to detect `farmgrass`.

## 17/03/2025
More National Trail name consolidation and shields, including South West Coast Path.
Also consolidate some some RWN section names.

## 16/03/2025
Shorten some brand names, usually if another name exists.
Suppress overly long (> 40 characters) brands and operators.
Shorten some names, where a rare longer version is used in place of a common shorter one.
Consolidate some National Trail names so that "names" like "King Charles III England Coast Path: East: Shotley Gate to Felixstowe Ferry" are shown instead as just "England Coast Path".

## 13/03/2025
Mud, scree, heath, scrub etc. are now extracted at a wider range of zoom levels,
Removed `shop=loan_shark`.  No longer in the data.
Removed `crossing=light_controlled`.  No longer in the data.
Removed `landmark=windsock`.  No longer in the data.
Added `shop=e-cigarette;convenience` as a synonym for `e-cigarette`, and various other similar synonyms.

## 09/03/2025
Parks etc. are now extracted at a range of zoom levels also based on way_area.
Lots of power infrastructure is now extracted at a range of zoom levels also based on way_area.

## 09/03/2025 AM
Historic now extracted at a range of zoom levels also based on way_area.
Education and hospitals in the `land1` layer are now extracted at a range of zoom levels between 8 and 14, with names extracted between 10 and 14.  Also retail, construction, brownfield, landfill, orchard, vineyard.

## 08/03/2025
Farmland, farmgrass, farmyard, forest, grass, meadow and residential in the `land1` layer (which is most of it) is now extracted at a range of zoom levels between 8 and 14, with names extracted between 10 and 14.
Reduced the threshold for military extraction at zoom 9.

## 07/03/2025
Moved "water area size extract at zoom" logic from "svwd01" style to the "sve01" extract code and adjusted zoom levels to make zoom 8 and 9 tiles smaller.  Also `industrial`, `commercial` and `railway` `landuse`, and various sand.
Small military areas are no longer all extracted at vector zoom 6 with names shown from 11+.  The range is now 7-14 for both.
Woodland in the `land1` layer (which is most of it) is now extracted at a range of zoom levels between 8 and 14, with names extracted between 10 and 14.

## 06/03/2025
Moved "island size extract at zoom" logic from "svwd01" style to the "sve01" extract code for zooms between 6 and 13.  Higher zoom levels are extracted at zoom level 14, and the decision to display is in the style .json.
Also similarly handled the extract for `landuse=recreation_ground`, `landuse=conservation`, `landuse=village_grean` and `leisure=nature_reseerve`.

## 02/03/2025
Extract linear `man_made=crane` as `railway=miniature`.
Treat `greenfield` as `farmgrass` rather than `construction`.

## 24/02/2025
Extract `place=sea` at zoom level 8.
Extract node and polygon `man_made=crane`.
Removed `information=noticeboard`, no longer in the data.

## 16/02/2025
Fixed bugs that were suppressing the display of palaeolontological sites.
Fixed bugs that were suppressing the display of eco health food shops.
`ford=Tidal_Causeway` has been renamed to the more normal `ford=tidal_causeway`.
Handle `police=checkpoint` as other checkpoints.  Added `police=offices` as other government offices.  Also `police=car_pound`, `police=detention`, `police=range`, `police=training_area`, `police=traffic_police`, `police=storage`, `police=dog_unit`, `police=horse`.

## 05/02/2025
Added `amenity=lost_property` and `amenity=lost_property_office` as offices.
Extract `ref` along with various `tourism` tags including `informationpnfs`.
Extract `highway=busway` as `highway=bus_guideway` rather than `service`.

## 02/02/2025
Extract `wetland=swamp`, `wetland=bog` and `wetland=string_bog` to be passed through as individual `natural` values.
Added some more values (e.g. `swamp`) to the unnamed extract code.

## 28/01/2025
Extract housenumbers not attached to buildings.
Extract address interpolation lines.

## 23/01/2025
Added `whitewater=put_in_out` as a variety of waterway access point.
Extract `emergency=access_point` and `highway=emergency_access_point` as `amenity=emergency_access_point` with `name` as `ref`.

## 18/01/2025
Show more `unclassified` `surface` values as `unpaved`.
Don't show `bridge=low_water_crossing` on a `waterway` as a `bridge`.
If a `waterway` is allegedly both a `bridge` and a `tunnel`, assume it is not really a bridge.
Also extract the `operator` value for LDPs.
Where a NWN does have a known operator and doesn't have a ref, have a go at constructing a ref.

## 16/01/2025
The `bridge` value is now a string not a boolean, containing `yes`, `levee` or blank.

## 14/01/2025
Fixed a bug in the tertiary / passing place logic

## 12/01/2025
Removed `natural=col` from taginfo and shared code, no longer in the data.
Added `"high_resolution": true` it increase resolution of z14 tiles, as suggested by https://github.com/systemed/tilemaker/discussions/792#discussioncomment-11773710
Extract `highway=turning_circle` from zoom 12.
If a tertiary road has `passing_places` and isn't oneway, junction, doesn't have "lanes" or any width set, assume that it's narrow.

## 05/01/2025
Handle `industrialbuilding` as per `industrial`; write out name and way_area at centroid.
Handle route relation membership for other node tags, including artworks and NCN mileposts.
Special-case some "sensibly named and important" LCNs, both for relation display and relation membershop display.  Unfortunately many LCNs are just wishlists and can't be included more generally.
Use `ref` on IWNs when appending to a relation list.
Use `name` on LCNs when appending to a relation list.
Exclude empty names/refs when creating a list of relations.
Also extract `parking_space`, because the vector code now interprets that directly.

## 04/01/2025
Also create `ncnrelationlist`, containing the refs of all cycling relations that node is a member of.

## 03/01/2025
(via shared lua) Extract an `orchard` landuse for plant nurseries, so that an orchard fill can be displayed.
For `informationmarker` and `informationroutemarker`, where a guidepost is a marker of a walking or horse route relation, create an `nwnrelationlist` containing the names all relations that the node is a member of.  Also set a `nhnrelatation_in_list` flag if one of the relations is a horse relation.

## 01/01/2025
Extract `place=island` from zoom 4 upwards, based on the way_area, up to 14.

## 30/12/2024
After moving the sluice gate / waterfall / weir / floating barrier consolidation from the shared lua to the raster-only code, the vector code was modified to extract linear `waterway=lock_gate`, `waterway=sluice_gate`, `waterway=waterfall`, `waterway=weir`, and `waterway=floating_barrier` to `linearbarrier` and point and (multi)polygon ones to `land1`.
Extract `natural=intermittentwetland` for intermittent wetland areas.

## 29/12/2024
Extract both the name (on a centroid) and area for more wood features.
Extract both the name (on a centroid) and area for deserts.
Extract both the name (on a centroid) and area for military barracks.
Support a couple more synynyms for civilian shooting ranges.
Extract both the name (on a centroid) and area for `leisure=hunting_stand` (sometimes used on shooting grounds in error).
Extract linear slipways into `transportation` as `leisure=slipway`.
Extract both the name (on a centroid) and area for orchards, vineyards and pedestrian areas.
Extract both the name (on a centroid) and area for breweries and nonspecific offices.
Handle breakwaters as per groynes.

## 28/12/2024
Fixed bug whereby some area aeroways were also handled as circular linear ones.
Extract both the name (on a centroid) and area for various area aeroway features.
Extract both the name (on a centroid) and area for more tourism features.
Extract both the name (on a centroid) and area for more `amenity=ferry_terminal`.
If a barrier is a closed way, suppress the name - the name probably belongs to an area that the barrier shares nodes with.
Extract both the name (on a centroid) and area for various power features.
Detect marine water-based power stations (wave power etc.) and exclude from regular "industrial" power stations.
Handle differently-sized `natural=bay` in the same way as `natural=water`.

## 27/12/2024
Ensure that tourist accommodation in historic watermills and windmills is correctly shown as tourist accommodation.
If a watermill or windmill is a museum or a historic building, assume that it is also a historic mill.
Use `tower` in addition to `tower:type` to classify various towers.
Moved `tourism=theme_park` to the list of objects for which object names are written separately for the centroid.
Updated README to improve formatting only.
Added `outlet` to the list of keys that are processed.
Extract buildings from vector zoom 11, which matches raster zoom 12.
Only write polygons for historic features that are actually polygons.
Extract closed areas of access land as `boundary=access_land` from zoom 6.
Fixed a bug whereby unsigned relations could escape into the vector tiles.
Extract names of marinas and harbours at centroid only.
Don't create buildings for more `building` objects where the value implies "not a building" (such as "no").
Extract names of most shops at centroid only.

## 26/12/2024
Tidy access values for various parking objects in lua to either "yes" or "no".
Consolidated centroid processing (no functional change).
Added more detail to README.
Use `driveway` (designed to be less prominent than a regular service road) for `parking_aisle` and `drive-though` as well as `driveway`.
Export `boundary=administative` together with the `name` and `admin_level`.
Changed the `place` layer export to use nodes only.
Fixed a bug whereby some electricity-only `amenity=fuel` were being extracted as fuel rather than chargng stations.

## 23/12/2024
Some amenities (`bicycle_rental` etc.) are extracted with an access value as well.
Detect `tower:type=ventilation` as a ventilation shaft.
Extract names of some features (parking areas etc.) at centroid only.

## 20/12/2024
Added "disused:amenity" and "was:amenity" to node keys so that these are processed into e.g. closed pubs.
Most generic lua processing is now shared between raster and vector.
Send `man_made=bridge` through to the rendering code as `building=bridge_area` to allow the vector code to display it better (no display change in raster).

## 19/12/2024
If an `aeroway=taxiway` has not been explicitly declared as an area, assume it is linear.
Handle intermittent drains and ditches, sending them through as `intdrain` and `intditch` respectively.

## 18/12/2024
Extract `highway=ford` for point fords.
Changed the minzoom on `highway=motorway_junction` extraction to 10.

## 16/12/2024
Extract dam area features as explicit area features (`waterway=damarea`) with a name at the centroid, which also has the feature way_area.

## 15/12/2024
Extract way_area for nature_reserves etc.
Check that national parks are closed before extracting them into `land2`.

## 14/12/2024
Extract railways from zoom 6.
Extract `railway=phone` as `emergency=phone`.
Extract `railway=wash` as a roof if not a building already.
Extract `railway=water_crane` as `historic=water_crane`.
Extract `railway=crane` (which are all linear) as miniature railways in their own right.
Extract a couple more historic railway features as "nonspecific".
Extract railway turntables as circular polygons  with a name.

## 13/12/2024
Extract some natural feature names as centroids.
Extract way_area for `tourism=attraction`.

## 11/12/2024
Extract dog parks into land1 so that they can be displayed separately (some are unnamed).
Extract `highway=motorway_junction` into `land1` with `name` and `ref` at zoom 14.
Extract university, school names etc. at the centroid.
Don't extract `barrier=ford` on ways with `highway` set - they will be extracted as highways.
Some ventilation shafts with unusual tagging were missing; these have now been included.
Extract `landuse=military` names at the centroid, along with the polygon `way_area`.

## 09/12/2024
Removed `surface=mud, sand` and `surface=sand, mud`, no longer in the data.

## 01/12/2024
Fix bug where the names of some regional cycleways were missing.
Treat `government=customs` as a government office.
If a `tourism=attraction` is also a `highway`, show as `highway`.
Write out boundary relations and call lua processing in the same way as routes.
Write out national park names at the centroid only

## 24/11/2024
Extract locked linear gates in a similar way to unlocked ones.
Extract linear lift gates in the same way.
Fixed bug where some former amenities were missing from former pub logic.
Added extract of pipelines at vector zoom 14.
Show more utility aerial pipeline markers.
Added `office=office` to the list of "nonspecific offices" that are handled.
Use more verge tags to detect verges.
Use `theatre:type` to detect concert halls.
Use `sport` to detect bowling alleys and places for skiing that are not tagged as that but are not tagged as anything else.
Added `shop=window_construction` as a synonym for `craft=window_construction`.
Added `shop=veterinary` as a synonym for `amenity=veterinary`.
Added `shop=key_cutter` as a synonym for `craft=key_cutter`.
Added `shop=financial_advice` as a synonym for `amenity=financial_advice`.
Added `shop=financial_advisor` as a synonym for `office=financial_advisor`.
Added `shop=carpenter` as a synonym for `craft=carpenter`.
Added `shop=dressmaker` as a synonym for `craft=dressmaker`.

## 22/11/2024
Extract the way_area for various park and garden features so that a map style can display the names of larger ones at lower zooms than smaller ones.
Extract [man_made=milk_churn_stand](https://taginfo.openstreetmap.org/tags/man_made=milk_churn_stand#overview) objects.

## 18/11/2024
Set minzoom for "natural=water" to 5-8 based on way_area.
Set minzoom for "leisure=nature_reserve" to 6-9 based on way_area.
If something is both a "natural=peak" and a "man_made=survey_point", display as the former.
Moved the extraction from "tourism=zoo" from zoom 9 to 14.
Extract the way_area for lots of "landuse" areas so that a map style can display the names of larger ones at lower zooms than smaller ones.
Extract the way_area for various beach and sand features so that a map style can display the names of larger ones at lower zooms than smaller ones.

## 17/11/2024
Added "aeroway=aerodrome" in "land2" to the list of "larger landuse" that gets separate centroid object extracted with the name.
Extract the way_area for "natural=water" areas so that a map style can display the names of larger ones at lower zooms than smaller ones.

## 14/11/2024
Moved the extraction of natural=intermittentwater from land2 to land1, to ensure that name appears.  "natural=flood_prone" is still in land2; a name is extracted for it but will likely be ignored as often a land1 feature for the same object will exist.
For some larger landuse, show the name via one object at the centroid rather than distributed in each polygon tile.
Extract names on centroids of larger landuse only, to work around https://github.com/maplibre/maplibre-gl-js/issues/5042 .

## 10/11/2024
Initial release.
