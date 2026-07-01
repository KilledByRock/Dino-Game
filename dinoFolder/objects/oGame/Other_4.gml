// set grid/tile set
#macro TS 32

//get tile in room
var _w = ceil(room_width / TS);
var _h = ceil(room_height / TS);

//create motion planning grid
global.mp_grid = mp_grid_create(0, 0, _w, _h, TS, TS);

//loop through every tile and add a single solid if its a wall
var _map = layer_tilemap_get_id("Tiles_wall");
//create 1x1 soild
for (var yy = 0; yy < _h; ++yy) {
	for (var xx = 0; xx < _w; ++xx) {
		var _t1 = tilemap_get(_map, xx, yy);
		if _t1 >= 1 and _t1 <= 47 {
			instance_create_layer(xx * TS, yy * TS, "Collisions", oSolid);
		}
	}
}
//add solid instances to grid
mp_grid_add_instances(global.mp_grid, oSolid, true);

