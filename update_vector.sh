#!/bin/bash
# -----------------------------------------------------------------------------
# update_vector.sh
#
# Copyright (C) 2024-2026  Andy Townsend
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.
# -----------------------------------------------------------------------------
# This is a helper script designed to call scripts to extract OSM data and
# create a .mbtiles file, make that available below apache, and install the
# latest json map style.
# See individual scripts for the parameters that each requires.
# -----------------------------------------------------------------------------
#
# The local user account we are using.
# "local_filesystem_user" is whichever non-root account is used to fetch from
# github.
#
local_filesystem_user=ajtown
local_webserver=https://map.atownsend.org.uk
#
cd /home/${local_filesystem_user}/src/SomeoneElse-style
sudo -u ${local_filesystem_user} git pull
#
cd /home/${local_filesystem_user}/src/SomeoneElse-vector-extract
sudo -u ${local_filesystem_user} git pull
#
cd /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display
sudo -u ${local_filesystem_user} git pull
#
#
# Run Tilemaker to create the vector tiles
#
mkdir -p /usr/local/share/lua/5.3/
cp /home/${local_filesystem_user}/src/SomeoneElse-style/shared_lua.lua /usr/local/share/lua/5.3/shared_lua_vector.lua
#
nice -n 15 sudo -u ${local_filesystem_user} /home/${local_filesystem_user}/src/SomeoneElse-vector-extract/sve_extract.sh /home/${local_filesystem_user}/src/SomeoneElse-vector-extract/resources/config-sve01.json /home/${local_filesystem_user}/src/SomeoneElse-vector-extract/resources/process-sve01.lua /home/${local_filesystem_user}/data/tilemaker_sve01.mbtiles  -27.57,34.5,40.17,71.64 nocoast   europe britain-and-ireland
#
sudo /home/${local_filesystem_user}/src/SomeoneElse-vector-extract/sve_into_apache.sh sve01 sve01 /home/${local_filesystem_user}/data/tilemaker_sve01.mbtiles   ${local_webserver} /etc/apache2/sites-available/000-default.conf /etc/apache2/sites-available/default-ssl.conf
#
#
# Create the svwd01, svwd08, svwd10, svwd13 and svwd14 styles from svwd00
lua /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_process_style.lua /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd00_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_style.json svwd01
lua /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_process_style.lua /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd00_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd08_style.json svwd08
lua /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_process_style.lua /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd00_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd10_style.json svwd10
lua /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_process_style.lua /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd00_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd13_style.json svwd13
lua /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_process_style.lua /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd00_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd14_style.json svwd14

#
# Create the svwd01cy style for Welsh from svwd01
#
cat /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_style.json | sed "s/{name}/{name_cy}/" > /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01cy_style.json 
chown ${local_filesystem_user} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01cy_style.json
#
# Create the svwd01en style for English from svwd01
#
cat /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_style.json | sed "s/{name}/{name_en}/" > /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01en_style.json 
chown ${local_filesystem_user} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01en_style.json 
#
# Create the svwd01ga style for Irish from svwd01
#
cat /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_style.json | sed "s/{name}/{name_ga}/" > /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01ga_style.json 
chown ${local_filesystem_user} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01ga_style.json 
#
# Create the svwd01gd style for Scots Gaelic from svwd01
#
cat /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_style.json | sed "s/{name}/{name_gd}/" > /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01gd_style.json 
chown ${local_filesystem_user} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01gd_style.json 
#
# Create the svwd06 style for Android Native from svwd01
#
cat /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_style.json | sed "s/viewport/map/" > /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd06_style.json 
chown ${local_filesystem_user} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd06_style.json 
#
#
# Create the nodebug version of the website from the debug version
#
cat /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_debug_langswitch_geocode.html | sed "s/enable_debug /\/\/enable_debug/"  > /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_nodebug_langswitch_geocode.html
cat /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_debug_geocode.html | sed "s/enable_debug /\/\/enable_debug/"  > /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_nodebug_geocode.html
#
#
# Load the svwd01 style into apache as svwd01 and svwd01d
#
sudo /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_into_apache.sh sve01 svwd01 ${local_webserver} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_spec.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_metadata.json /home/${local_filesystem_user}/src/tilemaker/server/static/fonts /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_nodebug_langswitch_geocode.html svwd01sprite /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources
sudo /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_into_apache.sh sve01 svwd01d ${local_webserver} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_spec.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_metadata.json /home/${local_filesystem_user}/src/tilemaker/server/static/fonts /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_debug_langswitch_geocode.html svwd01sprite /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources
#
# Load the svwd01cy style into apache
#
sudo /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_into_apache.sh sve01 svwd01cy ${local_webserver} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_spec.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_metadata.json /home/${local_filesystem_user}/src/tilemaker/server/static/fonts /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01cy_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_nodebug_geocode.html svwd01sprite /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources
#
# Load the svwd01en style into apache
#
sudo /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_into_apache.sh sve01 svwd01en ${local_webserver} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_spec.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_metadata.json /home/${local_filesystem_user}/src/tilemaker/server/static/fonts /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01en_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_nodebug_geocode.html svwd01sprite /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources
#
# Load the svwd01ga style into apache
#
sudo /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_into_apache.sh sve01 svwd01ga ${local_webserver} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_spec.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_metadata.json /home/${local_filesystem_user}/src/tilemaker/server/static/fonts /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01ga_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_nodebug_geocode.html svwd01sprite /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources
#
# Load the svwd01gd style into apache
#
sudo /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_into_apache.sh sve01 svwd01gd ${local_webserver} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_spec.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_metadata.json /home/${local_filesystem_user}/src/tilemaker/server/static/fonts /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01gd_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_nodebug_geocode.html svwd01sprite /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources
#
# Load the svwd06 style into apache
#
sudo /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_into_apache.sh sve01 svwd06 ${local_webserver} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd06_spec.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_metadata.json /home/${local_filesystem_user}/src/tilemaker/server/static/fonts /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd06_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd06_index.html svwd01sprite /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources
#
# Load the svwd08 styles into apache
#
sudo /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_into_apache.sh sve01 svwd08 ${local_webserver} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_spec.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_metadata.json /home/${local_filesystem_user}/src/tilemaker/server/static/fonts /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd08_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_nodebug_langswitch_geocode.html svwd01sprite /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources
sudo /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_into_apache.sh sve01 svwd08d ${local_webserver} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_spec.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_metadata.json /home/${local_filesystem_user}/src/tilemaker/server/static/fonts /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd08_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_debug_langswitch_geocode.html svwd01sprite /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources
#
# Load the svwd10 styles into apache
#
sudo /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_into_apache.sh sve01 svwd10 ${local_webserver} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_spec.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_metadata.json /home/${local_filesystem_user}/src/tilemaker/server/static/fonts /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd10_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_nodebug_langswitch_geocode.html svwd01sprite /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources
sudo /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_into_apache.sh sve01 svwd10d ${local_webserver} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_spec.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_metadata.json /home/${local_filesystem_user}/src/tilemaker/server/static/fonts /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd10_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_debug_langswitch_geocode.html svwd01sprite /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources
#
# Load the svwd13 styles into apache
#
sudo /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_into_apache.sh sve01 svwd13 ${local_webserver} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_spec.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_metadata.json /home/${local_filesystem_user}/src/tilemaker/server/static/fonts /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd13_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_nodebug_langswitch_geocode.html svwd01sprite /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources
sudo /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_into_apache.sh sve01 svwd13d ${local_webserver} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_spec.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_metadata.json /home/${local_filesystem_user}/src/tilemaker/server/static/fonts /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd13_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_debug_langswitch_geocode.html svwd01sprite /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources
#
# Load the svwd14 styles into apache
#
sudo /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_into_apache.sh sve01 svwd14 ${local_webserver} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_spec.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_metadata.json /home/${local_filesystem_user}/src/tilemaker/server/static/fonts /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd14_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_nodebug_langswitch_geocode.html svwd01sprite /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources
sudo /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/svwd_into_apache.sh sve01 svwd14d ${local_webserver} /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_spec.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_metadata.json /home/${local_filesystem_user}/src/tilemaker/server/static/fonts /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd14_style.json /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/svwd01_index_debug_langswitch_geocode.html svwd01sprite /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources

#
#
# Update the documentation
#
pandoc -s -f markdown -t html -H /home/${local_filesystem_user}/src/SomeoneElse-map/vector_header.html --metadata title="schema changelog" /home/${local_filesystem_user}/src/SomeoneElse-vector-extract/resources/changelog_sve01.md > /var/www/html/maps/map/changelog_sve01.html
#
pandoc -s -f markdown -t html -H /home/${local_filesystem_user}/src/SomeoneElse-map/vector_header.html --metadata title="style changelog" /home/${local_filesystem_user}/src/SomeoneElse-vector-web-display/resources/changelog_svwd01.md > /var/www/html/maps/map/changelog_svwd01.html
#

#
# Copy the latest Geocoder source over to the "vector" web area
#
cp /home/${local_filesystem_user}/src/maplibre-gl-geocoder/lib/maplibre-gl-geocoder.js /var/www/html/vector/
cp /home/${local_filesystem_user}/src/maplibre-gl-geocoder/lib/index.css /var/www/html/vector/maplibre-gl-geocoder.css
