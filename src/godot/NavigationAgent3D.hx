/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A 3D agent used to pathfind to a position while avoiding static and dynamic obstacles. The calculation can be used by the parent node to dynamically move it along the path. Requires navigation data to work correctly.
	Dynamic obstacles are avoided using RVO collision avoidance. Avoidance is computed before physics, so the pathfinding information can be used safely in the physics step.
	[b]Note:[/b] After setting the [member target_position] property, the [method get_next_path_position] method must be used once every physics frame to update the internal path logic of the navigation agent. The vector position it returns should be used as the next movement position for the agent's parent node.
	[b]Note:[/b] Several methods of this class, such as [method get_next_path_position], can trigger a new path calculation. Calling these in your callback to an agent's signal, such as [signal waypoint_reached], can cause infinite recursion. It is recommended to call these methods in the physics step or, alternatively, delay their call until the end of the frame (see [method Object.call_deferred] or [constant Object.CONNECT_DEFERRED]).
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class NavigationAgent3D extends godot.Node {
	public function new();
#if use_properties
	/**
		If set, a new navigation path from the current agent position to the [member target_position] is requested from the NavigationServer.
	**/
	@:index(null)
	@:getter("get_target_position")
	@:setter("set_target_position")
	@:reassignOnSubfieldEdit(set_target_position_impl, x, y, z)
	public var target_position(get, set) : godot.Vector3;
#else

	/**
		If set, a new navigation path from the current agent position to the [member target_position] is requested from the NavigationServer.
	**/
	@:index(null)
	@:getter("get_target_position")
	@:setter("set_target_position")
	public var target_position : godot.Vector3;
#end
#if use_properties
	/**
		The distance threshold before a path point is considered to be reached. This allows agents to not have to hit a path point on the path exactly, but only to reach its general area. If this value is set too high, the NavigationAgent will skip points on the path, which can lead to it leaving the navigation mesh. If this value is set too low, the NavigationAgent will be stuck in a repath loop because it will constantly overshoot the distance to the next point on each physics frame update.
	**/
	@:index(null)
	@:getter("get_path_desired_distance")
	@:setter("set_path_desired_distance")
	public var path_desired_distance(get, set) : Float;
#else

	/**
		The distance threshold before a path point is considered to be reached. This allows agents to not have to hit a path point on the path exactly, but only to reach its general area. If this value is set too high, the NavigationAgent will skip points on the path, which can lead to it leaving the navigation mesh. If this value is set too low, the NavigationAgent will be stuck in a repath loop because it will constantly overshoot the distance to the next point on each physics frame update.
	**/
	@:index(null)
	@:getter("get_path_desired_distance")
	@:setter("set_path_desired_distance")
	public var path_desired_distance : Float;
#end
#if use_properties
	/**
		The distance threshold before the target is considered to be reached. On reaching the target, [signal target_reached] is emitted and navigation ends (see [method is_navigation_finished] and [signal navigation_finished]).
		You can make navigation end early by setting this property to a value greater than [member path_desired_distance] (navigation will end before reaching the last waypoint).
		You can also make navigation end closer to the target than each individual path position by setting this property to a value lower than [member path_desired_distance] (navigation won't immediately end when reaching the last waypoint). However, if the value set is too low, the agent will be stuck in a repath loop because it will constantly overshoot the distance to the target on each physics frame update.
	**/
	@:index(null)
	@:getter("get_target_desired_distance")
	@:setter("set_target_desired_distance")
	public var target_desired_distance(get, set) : Float;
#else

	/**
		The distance threshold before the target is considered to be reached. On reaching the target, [signal target_reached] is emitted and navigation ends (see [method is_navigation_finished] and [signal navigation_finished]).
		You can make navigation end early by setting this property to a value greater than [member path_desired_distance] (navigation will end before reaching the last waypoint).
		You can also make navigation end closer to the target than each individual path position by setting this property to a value lower than [member path_desired_distance] (navigation won't immediately end when reaching the last waypoint). However, if the value set is too low, the agent will be stuck in a repath loop because it will constantly overshoot the distance to the target on each physics frame update.
	**/
	@:index(null)
	@:getter("get_target_desired_distance")
	@:setter("set_target_desired_distance")
	public var target_desired_distance : Float;
#end
#if use_properties
	/**
		The height offset is subtracted from the y-axis value of any vector path position for this NavigationAgent. The NavigationAgent height offset does not change or influence the navigation mesh or pathfinding query result. Additional navigation maps that use regions with navigation meshes that the developer baked with appropriate agent radius or height values are required to support different-sized agents.
	**/
	@:index(null)
	@:getter("get_path_height_offset")
	@:setter("set_path_height_offset")
	public var path_height_offset(get, set) : Float;
#else

	/**
		The height offset is subtracted from the y-axis value of any vector path position for this NavigationAgent. The NavigationAgent height offset does not change or influence the navigation mesh or pathfinding query result. Additional navigation maps that use regions with navigation meshes that the developer baked with appropriate agent radius or height values are required to support different-sized agents.
	**/
	@:index(null)
	@:getter("get_path_height_offset")
	@:setter("set_path_height_offset")
	public var path_height_offset : Float;
#end
#if use_properties
	/**
		The maximum distance the agent is allowed away from the ideal path to the final position. This can happen due to trying to avoid collisions. When the maximum distance is exceeded, it recalculates the ideal path.
	**/
	@:index(null)
	@:getter("get_path_max_distance")
	@:setter("set_path_max_distance")
	public var path_max_distance(get, set) : Float;
#else

	/**
		The maximum distance the agent is allowed away from the ideal path to the final position. This can happen due to trying to avoid collisions. When the maximum distance is exceeded, it recalculates the ideal path.
	**/
	@:index(null)
	@:getter("get_path_max_distance")
	@:setter("set_path_max_distance")
	public var path_max_distance : Float;
#end
#if use_properties
	/**
		A bitfield determining which navigation layers of navigation regions this agent will use to calculate a path. Changing it during runtime will clear the current navigation path and generate a new one, according to the new navigation layers.
	**/
	@:index(null)
	@:getter("get_navigation_layers")
	@:setter("set_navigation_layers")
	public var navigation_layers(get, set) : Int;
#else

	/**
		A bitfield determining which navigation layers of navigation regions this agent will use to calculate a path. Changing it during runtime will clear the current navigation path and generate a new one, according to the new navigation layers.
	**/
	@:index(null)
	@:getter("get_navigation_layers")
	@:setter("set_navigation_layers")
	public var navigation_layers : Int;
#end
#if !use_properties
	/**
		The pathfinding algorithm used in the path query.
	**/
	@:index(null)
	@:getter("get_pathfinding_algorithm")
	@:setter("set_pathfinding_algorithm")
	public var pathfinding_algorithm : Int;
#end
#if !use_properties
	/**
		The path postprocessing applied to the raw path corridor found by the [member pathfinding_algorithm].
	**/
	@:index(null)
	@:getter("get_path_postprocessing")
	@:setter("set_path_postprocessing")
	public var path_postprocessing : Int;
#end
#if !use_properties
	/**
		Additional information to return with the navigation path.
	**/
	@:index(null)
	@:getter("get_path_metadata_flags")
	@:setter("set_path_metadata_flags")
	public var path_metadata_flags : Int;
#end
#if use_properties
	/**
		If [code]true[/code] a simplified version of the path will be returned with less critical path points removed. The simplification amount is controlled by [member simplify_epsilon]. The simplification uses a variant of Ramer-Douglas-Peucker algorithm for curve point decimation.
		Path simplification can be helpful to mitigate various path following issues that can arise with certain agent types and script behaviors. E.g. "steering" agents or avoidance in "open fields".
	**/
	@:index(null)
	@:getter("get_simplify_path")
	@:setter("set_simplify_path")
	public var simplify_path(get, set) : Bool;
#else

	/**
		If [code]true[/code] a simplified version of the path will be returned with less critical path points removed. The simplification amount is controlled by [member simplify_epsilon]. The simplification uses a variant of Ramer-Douglas-Peucker algorithm for curve point decimation.
		Path simplification can be helpful to mitigate various path following issues that can arise with certain agent types and script behaviors. E.g. "steering" agents or avoidance in "open fields".
	**/
	@:index(null)
	@:getter("get_simplify_path")
	@:setter("set_simplify_path")
	public var simplify_path : Bool;
#end
#if use_properties
	/**
		The path simplification amount in worlds units.
	**/
	@:index(null)
	@:getter("get_simplify_epsilon")
	@:setter("set_simplify_epsilon")
	public var simplify_epsilon(get, set) : Float;
#else

	/**
		The path simplification amount in worlds units.
	**/
	@:index(null)
	@:getter("get_simplify_epsilon")
	@:setter("set_simplify_epsilon")
	public var simplify_epsilon : Float;
#end
#if use_properties
	/**
		The maximum allowed length of the returned path in world units. A path will be clipped when going over this length.
	**/
	@:index(null)
	@:getter("get_path_return_max_length")
	@:setter("set_path_return_max_length")
	public var path_return_max_length(get, set) : Float;
#else

	/**
		The maximum allowed length of the returned path in world units. A path will be clipped when going over this length.
	**/
	@:index(null)
	@:getter("get_path_return_max_length")
	@:setter("set_path_return_max_length")
	public var path_return_max_length : Float;
#end
#if use_properties
	/**
		The maximum allowed radius in world units that the returned path can be from the path start. The path will be clipped when going over this radius. Compared to [member path_return_max_length], this allows the agent to go that much further, if they need to walk around a corner.
		[b]Note:[/b] This will perform a sphere clip considering only the actual navigation mesh path points with the first path position being the sphere's center.
	**/
	@:index(null)
	@:getter("get_path_return_max_radius")
	@:setter("set_path_return_max_radius")
	public var path_return_max_radius(get, set) : Float;
#else

	/**
		The maximum allowed radius in world units that the returned path can be from the path start. The path will be clipped when going over this radius. Compared to [member path_return_max_length], this allows the agent to go that much further, if they need to walk around a corner.
		[b]Note:[/b] This will perform a sphere clip considering only the actual navigation mesh path points with the first path position being the sphere's center.
	**/
	@:index(null)
	@:getter("get_path_return_max_radius")
	@:setter("set_path_return_max_radius")
	public var path_return_max_radius : Float;
#end
#if use_properties
	/**
		The maximum number of polygons that are searched before the pathfinding cancels the search for a path to the (possibly unreachable or very far away) target position polygon. In this case the pathfinding resets and builds a path from the start polygon to the polygon that was found closest to the target position so far. A value of [code]0[/code] or below counts as unlimited. In case of unlimited the pathfinding will search all polygons connected with the start polygon until either the target position polygon is found or all available polygon search options are exhausted.
	**/
	@:index(null)
	@:getter("get_path_search_max_polygons")
	@:setter("set_path_search_max_polygons")
	public var path_search_max_polygons(get, set) : Int;
#else

	/**
		The maximum number of polygons that are searched before the pathfinding cancels the search for a path to the (possibly unreachable or very far away) target position polygon. In this case the pathfinding resets and builds a path from the start polygon to the polygon that was found closest to the target position so far. A value of [code]0[/code] or below counts as unlimited. In case of unlimited the pathfinding will search all polygons connected with the start polygon until either the target position polygon is found or all available polygon search options are exhausted.
	**/
	@:index(null)
	@:getter("get_path_search_max_polygons")
	@:setter("set_path_search_max_polygons")
	public var path_search_max_polygons : Int;
#end
#if use_properties
	/**
		The maximum distance a searched polygon can be away from the start polygon before the pathfinding cancels the search for a path to the (possibly unreachable or very far away) target position polygon. In this case the pathfinding resets and builds a path from the start polygon to the polygon that was found closest to the target position so far. A value of [code]0[/code] or below counts as unlimited. In case of unlimited the pathfinding will search all polygons connected with the start polygon until either the target position polygon is found or all available polygon search options are exhausted.
	**/
	@:index(null)
	@:getter("get_path_search_max_distance")
	@:setter("set_path_search_max_distance")
	public var path_search_max_distance(get, set) : Float;
#else

	/**
		The maximum distance a searched polygon can be away from the start polygon before the pathfinding cancels the search for a path to the (possibly unreachable or very far away) target position polygon. In this case the pathfinding resets and builds a path from the start polygon to the polygon that was found closest to the target position so far. A value of [code]0[/code] or below counts as unlimited. In case of unlimited the pathfinding will search all polygons connected with the start polygon until either the target position polygon is found or all available polygon search options are exhausted.
	**/
	@:index(null)
	@:getter("get_path_search_max_distance")
	@:setter("set_path_search_max_distance")
	public var path_search_max_distance : Float;
#end
#if use_properties
	/**
		If [code]true[/code] the agent is registered for an RVO avoidance callback on the [NavigationServer3D]. When [member velocity] is set and the processing is completed a [code]safe_velocity[/code] Vector3 is received with a signal connection to [signal velocity_computed]. Avoidance processing with many registered agents has a significant performance cost and should only be enabled on agents that currently require it.
	**/
	@:index(null)
	@:getter("get_avoidance_enabled")
	@:setter("set_avoidance_enabled")
	public var avoidance_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code] the agent is registered for an RVO avoidance callback on the [NavigationServer3D]. When [member velocity] is set and the processing is completed a [code]safe_velocity[/code] Vector3 is received with a signal connection to [signal velocity_computed]. Avoidance processing with many registered agents has a significant performance cost and should only be enabled on agents that currently require it.
	**/
	@:index(null)
	@:getter("get_avoidance_enabled")
	@:setter("set_avoidance_enabled")
	public var avoidance_enabled : Bool;
#end
#if use_properties
	/**
		Sets the new wanted velocity for the agent. The avoidance simulation will try to fulfill this velocity if possible but will modify it to avoid collision with other agents and obstacles. When an agent is teleported to a new position, use [method set_velocity_forced] as well to reset the internal simulation velocity.
	**/
	@:index(null)
	@:getter("get_velocity")
	@:setter("set_velocity")
	@:reassignOnSubfieldEdit(set_velocity_impl, x, y, z)
	public var velocity(get, set) : godot.Vector3;
#else

	/**
		Sets the new wanted velocity for the agent. The avoidance simulation will try to fulfill this velocity if possible but will modify it to avoid collision with other agents and obstacles. When an agent is teleported to a new position, use [method set_velocity_forced] as well to reset the internal simulation velocity.
	**/
	@:index(null)
	@:getter("get_velocity")
	@:setter("set_velocity")
	public var velocity : godot.Vector3;
#end
#if use_properties
	/**
		The height of the avoidance agent. Agents will ignore other agents or obstacles that are above or below their current position + height in 2D avoidance. Does nothing in 3D avoidance which uses radius spheres alone.
	**/
	@:index(null)
	@:getter("get_height")
	@:setter("set_height")
	public var height(get, set) : Float;
#else

	/**
		The height of the avoidance agent. Agents will ignore other agents or obstacles that are above or below their current position + height in 2D avoidance. Does nothing in 3D avoidance which uses radius spheres alone.
	**/
	@:index(null)
	@:getter("get_height")
	@:setter("set_height")
	public var height : Float;
#end
#if use_properties
	/**
		The radius of the avoidance agent. This is the "body" of the avoidance agent and not the avoidance maneuver starting radius (which is controlled by [member neighbor_distance]).
		Does not affect normal pathfinding. To change an actor's pathfinding radius bake [NavigationMesh] resources with a different [member NavigationMesh.agent_radius] property and use different navigation maps for each actor size.
	**/
	@:index(null)
	@:getter("get_radius")
	@:setter("set_radius")
	public var radius(get, set) : Float;
#else

	/**
		The radius of the avoidance agent. This is the "body" of the avoidance agent and not the avoidance maneuver starting radius (which is controlled by [member neighbor_distance]).
		Does not affect normal pathfinding. To change an actor's pathfinding radius bake [NavigationMesh] resources with a different [member NavigationMesh.agent_radius] property and use different navigation maps for each actor size.
	**/
	@:index(null)
	@:getter("get_radius")
	@:setter("set_radius")
	public var radius : Float;
#end
#if use_properties
	/**
		The distance to search for other agents.
	**/
	@:index(null)
	@:getter("get_neighbor_distance")
	@:setter("set_neighbor_distance")
	public var neighbor_distance(get, set) : Float;
#else

	/**
		The distance to search for other agents.
	**/
	@:index(null)
	@:getter("get_neighbor_distance")
	@:setter("set_neighbor_distance")
	public var neighbor_distance : Float;
#end
#if use_properties
	/**
		The maximum number of neighbors for the agent to consider.
	**/
	@:index(null)
	@:getter("get_max_neighbors")
	@:setter("set_max_neighbors")
	public var max_neighbors(get, set) : Int;
#else

	/**
		The maximum number of neighbors for the agent to consider.
	**/
	@:index(null)
	@:getter("get_max_neighbors")
	@:setter("set_max_neighbors")
	public var max_neighbors : Int;
#end
#if use_properties
	/**
		The minimal amount of time for which this agent's velocities, that are computed with the collision avoidance algorithm, are safe with respect to other agents. The larger the number, the sooner the agent will respond to other agents, but less freedom in choosing its velocities. A too high value will slow down agents movement considerably. Must be positive.
	**/
	@:index(null)
	@:getter("get_time_horizon_agents")
	@:setter("set_time_horizon_agents")
	public var time_horizon_agents(get, set) : Float;
#else

	/**
		The minimal amount of time for which this agent's velocities, that are computed with the collision avoidance algorithm, are safe with respect to other agents. The larger the number, the sooner the agent will respond to other agents, but less freedom in choosing its velocities. A too high value will slow down agents movement considerably. Must be positive.
	**/
	@:index(null)
	@:getter("get_time_horizon_agents")
	@:setter("set_time_horizon_agents")
	public var time_horizon_agents : Float;
#end
#if use_properties
	/**
		The minimal amount of time for which this agent's velocities, that are computed with the collision avoidance algorithm, are safe with respect to static avoidance obstacles. The larger the number, the sooner the agent will respond to static avoidance obstacles, but less freedom in choosing its velocities. A too high value will slow down agents movement considerably. Must be positive.
	**/
	@:index(null)
	@:getter("get_time_horizon_obstacles")
	@:setter("set_time_horizon_obstacles")
	public var time_horizon_obstacles(get, set) : Float;
#else

	/**
		The minimal amount of time for which this agent's velocities, that are computed with the collision avoidance algorithm, are safe with respect to static avoidance obstacles. The larger the number, the sooner the agent will respond to static avoidance obstacles, but less freedom in choosing its velocities. A too high value will slow down agents movement considerably. Must be positive.
	**/
	@:index(null)
	@:getter("get_time_horizon_obstacles")
	@:setter("set_time_horizon_obstacles")
	public var time_horizon_obstacles : Float;
#end
#if use_properties
	/**
		The maximum speed that an agent can move.
	**/
	@:index(null)
	@:getter("get_max_speed")
	@:setter("set_max_speed")
	public var max_speed(get, set) : Float;
#else

	/**
		The maximum speed that an agent can move.
	**/
	@:index(null)
	@:getter("get_max_speed")
	@:setter("set_max_speed")
	public var max_speed : Float;
#end
#if use_properties
	/**
		If [code]true[/code], the agent calculates avoidance velocities in 3D omnidirectionally, e.g. for games that take place in air, underwater or space. Agents using 3D avoidance only avoid other agents using 3D avoidance, and react to radius-based avoidance obstacles. They ignore any vertex-based obstacles.
		If [code]false[/code], the agent calculates avoidance velocities in 2D along the x and z-axes, ignoring the y-axis. Agents using 2D avoidance only avoid other agents using 2D avoidance, and react to radius-based avoidance obstacles or vertex-based avoidance obstacles. Other agents using 2D avoidance that are below or above their current position including [member height] are ignored.
	**/
	@:index(null)
	@:getter("get_use_3d_avoidance")
	@:setter("set_use_3d_avoidance")
	public var use_3d_avoidance(get, set) : Bool;
#else

	/**
		If [code]true[/code], the agent calculates avoidance velocities in 3D omnidirectionally, e.g. for games that take place in air, underwater or space. Agents using 3D avoidance only avoid other agents using 3D avoidance, and react to radius-based avoidance obstacles. They ignore any vertex-based obstacles.
		If [code]false[/code], the agent calculates avoidance velocities in 2D along the x and z-axes, ignoring the y-axis. Agents using 2D avoidance only avoid other agents using 2D avoidance, and react to radius-based avoidance obstacles or vertex-based avoidance obstacles. Other agents using 2D avoidance that are below or above their current position including [member height] are ignored.
	**/
	@:index(null)
	@:getter("get_use_3d_avoidance")
	@:setter("set_use_3d_avoidance")
	public var use_3d_avoidance : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], and the agent uses 2D avoidance, it will remember the set y-axis velocity and reapply it after the avoidance step. While 2D avoidance has no y-axis and simulates on a flat plane this setting can help to soften the most obvious clipping on uneven 3D geometry.
	**/
	@:index(null)
	@:getter("get_keep_y_velocity")
	@:setter("set_keep_y_velocity")
	public var keep_y_velocity(get, set) : Bool;
#else

	/**
		If [code]true[/code], and the agent uses 2D avoidance, it will remember the set y-axis velocity and reapply it after the avoidance step. While 2D avoidance has no y-axis and simulates on a flat plane this setting can help to soften the most obvious clipping on uneven 3D geometry.
	**/
	@:index(null)
	@:getter("get_keep_y_velocity")
	@:setter("set_keep_y_velocity")
	public var keep_y_velocity : Bool;
#end
#if use_properties
	/**
		A bitfield determining the avoidance layers for this NavigationAgent. Other agents with a matching bit on the [member avoidance_mask] will avoid this agent.
	**/
	@:index(null)
	@:getter("get_avoidance_layers")
	@:setter("set_avoidance_layers")
	public var avoidance_layers(get, set) : Int;
#else

	/**
		A bitfield determining the avoidance layers for this NavigationAgent. Other agents with a matching bit on the [member avoidance_mask] will avoid this agent.
	**/
	@:index(null)
	@:getter("get_avoidance_layers")
	@:setter("set_avoidance_layers")
	public var avoidance_layers : Int;
#end
#if use_properties
	/**
		A bitfield determining what other avoidance agents and obstacles this NavigationAgent will avoid when a bit matches at least one of their [member avoidance_layers].
	**/
	@:index(null)
	@:getter("get_avoidance_mask")
	@:setter("set_avoidance_mask")
	public var avoidance_mask(get, set) : Int;
#else

	/**
		A bitfield determining what other avoidance agents and obstacles this NavigationAgent will avoid when a bit matches at least one of their [member avoidance_layers].
	**/
	@:index(null)
	@:getter("get_avoidance_mask")
	@:setter("set_avoidance_mask")
	public var avoidance_mask : Int;
#end
#if use_properties
	/**
		The agent does not adjust the velocity for other agents that would match the [member avoidance_mask] but have a lower [member avoidance_priority]. This in turn makes the other agents with lower priority adjust their velocities even more to avoid collision with this agent.
	**/
	@:index(null)
	@:getter("get_avoidance_priority")
	@:setter("set_avoidance_priority")
	public var avoidance_priority(get, set) : Float;
#else

	/**
		The agent does not adjust the velocity for other agents that would match the [member avoidance_mask] but have a lower [member avoidance_priority]. This in turn makes the other agents with lower priority adjust their velocities even more to avoid collision with this agent.
	**/
	@:index(null)
	@:getter("get_avoidance_priority")
	@:setter("set_avoidance_priority")
	public var avoidance_priority : Float;
#end
#if use_properties
	/**
		If [code]true[/code] shows debug visuals for this agent.
	**/
	@:index(null)
	@:getter("get_debug_enabled")
	@:setter("set_debug_enabled")
	public var debug_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code] shows debug visuals for this agent.
	**/
	@:index(null)
	@:getter("get_debug_enabled")
	@:setter("set_debug_enabled")
	public var debug_enabled : Bool;
#end
#if use_properties
	/**
		If [code]true[/code] uses the defined [member debug_path_custom_color] for this agent instead of global color.
	**/
	@:index(null)
	@:getter("get_debug_use_custom")
	@:setter("set_debug_use_custom")
	public var debug_use_custom(get, set) : Bool;
#else

	/**
		If [code]true[/code] uses the defined [member debug_path_custom_color] for this agent instead of global color.
	**/
	@:index(null)
	@:getter("get_debug_use_custom")
	@:setter("set_debug_use_custom")
	public var debug_use_custom : Bool;
#end
#if use_properties
	/**
		If [member debug_use_custom] is [code]true[/code] uses this color for this agent instead of global color.
	**/
	@:index(null)
	@:getter("get_debug_path_custom_color")
	@:setter("set_debug_path_custom_color")
	@:reassignOnSubfieldEdit(set_debug_path_custom_color_impl)
	public var debug_path_custom_color(get, set) : godot.Color;
#else

	/**
		If [member debug_use_custom] is [code]true[/code] uses this color for this agent instead of global color.
	**/
	@:index(null)
	@:getter("get_debug_path_custom_color")
	@:setter("set_debug_path_custom_color")
	public var debug_path_custom_color : godot.Color;
#end
#if use_properties
	/**
		If [member debug_use_custom] is [code]true[/code] uses this rasterized point size for rendering path points for this agent instead of global point size.
	**/
	@:index(null)
	@:getter("get_debug_path_custom_point_size")
	@:setter("set_debug_path_custom_point_size")
	public var debug_path_custom_point_size(get, set) : Float;
#else

	/**
		If [member debug_use_custom] is [code]true[/code] uses this rasterized point size for rendering path points for this agent instead of global point size.
	**/
	@:index(null)
	@:getter("get_debug_path_custom_point_size")
	@:setter("set_debug_path_custom_point_size")
	public var debug_path_custom_point_size : Float;
#end
	/**
		Returns the [RID] of this agent on the [NavigationServer3D].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2944877500.)
	@:hash_compatibility(null)
	@:nativeName("get_rid")
	public function get_rid():godot.RID;
#if use_properties
	public extern inline function set_avoidance_enabled(v: Bool): Bool {
		set_avoidance_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_avoidance_enabled")
	@:native("set_avoidance_enabled")
	public function set_avoidance_enabled_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_avoidance_enabled")
	public function set_avoidance_enabled(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_avoidance_enabled")
	public function get_avoidance_enabled():Bool;
#if use_properties
	public extern inline function set_path_desired_distance(v: Float): Float {
		set_path_desired_distance_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_path_desired_distance")
	@:native("set_path_desired_distance")
	@:argMeta(0, ":meta"("float"))
	public function set_path_desired_distance_impl(@:meta("float") desired_distance:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_path_desired_distance")
	@:argMeta(0, ":meta"("float"))
	public function set_path_desired_distance(@:meta("float") desired_distance:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_path_desired_distance")
	public function get_path_desired_distance():Float;
#if use_properties
	public extern inline function set_target_desired_distance(v: Float): Float {
		set_target_desired_distance_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_target_desired_distance")
	@:native("set_target_desired_distance")
	@:argMeta(0, ":meta"("float"))
	public function set_target_desired_distance_impl(@:meta("float") desired_distance:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_target_desired_distance")
	@:argMeta(0, ":meta"("float"))
	public function set_target_desired_distance(@:meta("float") desired_distance:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_target_desired_distance")
	public function get_target_desired_distance():Float;
#if use_properties
	public extern inline function set_radius(v: Float): Float {
		set_radius_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_radius")
	@:native("set_radius")
	@:argMeta(0, ":meta"("float"))
	public function set_radius_impl(@:meta("float") radius:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_radius")
	@:argMeta(0, ":meta"("float"))
	public function set_radius(@:meta("float") radius:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_radius")
	public function get_radius():Float;
#if use_properties
	public extern inline function set_height(v: Float): Float {
		set_height_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_height")
	@:native("set_height")
	@:argMeta(0, ":meta"("float"))
	public function set_height_impl(@:meta("float") height:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_height")
	@:argMeta(0, ":meta"("float"))
	public function set_height(@:meta("float") height:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_height")
	public function get_height():Float;
#if use_properties
	public extern inline function set_path_height_offset(v: Float): Float {
		set_path_height_offset_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_path_height_offset")
	@:native("set_path_height_offset")
	@:argMeta(0, ":meta"("float"))
	public function set_path_height_offset_impl(@:meta("float") path_height_offset:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_path_height_offset")
	@:argMeta(0, ":meta"("float"))
	public function set_path_height_offset(@:meta("float") path_height_offset:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_path_height_offset")
	public function get_path_height_offset():Float;
#if use_properties
	public extern inline function set_use_3d_avoidance(v: Bool): Bool {
		set_use_3d_avoidance_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_3d_avoidance")
	@:native("set_use_3d_avoidance")
	public function set_use_3d_avoidance_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_3d_avoidance")
	public function set_use_3d_avoidance(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_use_3d_avoidance")
	public function get_use_3d_avoidance():Bool;
#if use_properties
	public extern inline function set_keep_y_velocity(v: Bool): Bool {
		set_keep_y_velocity_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_keep_y_velocity")
	@:native("set_keep_y_velocity")
	public function set_keep_y_velocity_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_keep_y_velocity")
	public function set_keep_y_velocity(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_keep_y_velocity")
	public function get_keep_y_velocity():Bool;
#if use_properties
	public extern inline function set_neighbor_distance(v: Float): Float {
		set_neighbor_distance_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_neighbor_distance")
	@:native("set_neighbor_distance")
	@:argMeta(0, ":meta"("float"))
	public function set_neighbor_distance_impl(@:meta("float") neighbor_distance:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_neighbor_distance")
	@:argMeta(0, ":meta"("float"))
	public function set_neighbor_distance(@:meta("float") neighbor_distance:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_neighbor_distance")
	public function get_neighbor_distance():Float;
#if use_properties
	public extern inline function set_max_neighbors(v: Int): Int {
		set_max_neighbors_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_max_neighbors")
	@:native("set_max_neighbors")
	@:argMeta(0, ":meta"("int32"))
	public function set_max_neighbors_impl(@:meta("int32") max_neighbors:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_max_neighbors")
	@:argMeta(0, ":meta"("int32"))
	public function set_max_neighbors(@:meta("int32") max_neighbors:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_max_neighbors")
	public function get_max_neighbors():Int;
#if use_properties
	public extern inline function set_time_horizon_agents(v: Float): Float {
		set_time_horizon_agents_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_time_horizon_agents")
	@:native("set_time_horizon_agents")
	@:argMeta(0, ":meta"("float"))
	public function set_time_horizon_agents_impl(@:meta("float") time_horizon:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_time_horizon_agents")
	@:argMeta(0, ":meta"("float"))
	public function set_time_horizon_agents(@:meta("float") time_horizon:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_time_horizon_agents")
	public function get_time_horizon_agents():Float;
#if use_properties
	public extern inline function set_time_horizon_obstacles(v: Float): Float {
		set_time_horizon_obstacles_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_time_horizon_obstacles")
	@:native("set_time_horizon_obstacles")
	@:argMeta(0, ":meta"("float"))
	public function set_time_horizon_obstacles_impl(@:meta("float") time_horizon:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_time_horizon_obstacles")
	@:argMeta(0, ":meta"("float"))
	public function set_time_horizon_obstacles(@:meta("float") time_horizon:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_time_horizon_obstacles")
	public function get_time_horizon_obstacles():Float;
#if use_properties
	public extern inline function set_max_speed(v: Float): Float {
		set_max_speed_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_max_speed")
	@:native("set_max_speed")
	@:argMeta(0, ":meta"("float"))
	public function set_max_speed_impl(@:meta("float") max_speed:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_max_speed")
	@:argMeta(0, ":meta"("float"))
	public function set_max_speed(@:meta("float") max_speed:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_max_speed")
	public function get_max_speed():Float;
#if use_properties
	public extern inline function set_path_max_distance(v: Float): Float {
		set_path_max_distance_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_path_max_distance")
	@:native("set_path_max_distance")
	@:argMeta(0, ":meta"("float"))
	public function set_path_max_distance_impl(@:meta("float") max_speed:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_path_max_distance")
	@:argMeta(0, ":meta"("float"))
	public function set_path_max_distance(@:meta("float") max_speed:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(191475506)
	@:hash_compatibility(null)
	@:nativeName("get_path_max_distance")
	public function get_path_max_distance():Float;
#if use_properties
	public extern inline function set_navigation_layers(v: Int): Int {
		set_navigation_layers_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_navigation_layers")
	@:native("set_navigation_layers")
	@:argMeta(0, ":meta"("uint32"))
	public function set_navigation_layers_impl(@:meta("uint32") navigation_layers:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_navigation_layers")
	@:argMeta(0, ":meta"("uint32"))
	public function set_navigation_layers(@:meta("uint32") navigation_layers:Int):Void;

#end
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_navigation_layers")
	public function get_navigation_layers():Int;
	/**
		Based on [param value], enables or disables the specified layer in the [member navigation_layers] bitmask, given a [param layer_number] between 1 and 32.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_navigation_layer_value")
	@:argMeta(0, ":meta"("int32"))
	public function set_navigation_layer_value(@:meta("int32") layer_number:Int, value:Bool):Void;
	/**
		Returns whether or not the specified layer of the [member navigation_layers] bitmask is enabled, given a [param layer_number] between 1 and 32.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("get_navigation_layer_value")
	@:argMeta(0, ":meta"("int32"))
	public function get_navigation_layer_value(@:meta("int32") layer_number:Int):Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(394560454)
	@:hash_compatibility(null)
	@:nativeName("set_pathfinding_algorithm")
	public function set_pathfinding_algorithm(pathfinding_algorithm:godot.NavigationPathQueryParameters3D_PathfindingAlgorithm):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3398491350.)
	@:hash_compatibility(null)
	@:nativeName("get_pathfinding_algorithm")
	public function get_pathfinding_algorithm():godot.NavigationPathQueryParameters3D_PathfindingAlgorithm;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2267362344.)
	@:hash_compatibility(null)
	@:nativeName("set_path_postprocessing")
	public function set_path_postprocessing(path_postprocessing:godot.NavigationPathQueryParameters3D_PathPostProcessing):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3883858360.)
	@:hash_compatibility(null)
	@:nativeName("get_path_postprocessing")
	public function get_path_postprocessing():godot.NavigationPathQueryParameters3D_PathPostProcessing;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2713846708.)
	@:hash_compatibility(null)
	@:nativeName("set_path_metadata_flags")
	public function set_path_metadata_flags(flags:godot.NavigationPathQueryParameters3D_PathMetadataFlags):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1582332802)
	@:hash_compatibility(null)
	@:nativeName("get_path_metadata_flags")
	public function get_path_metadata_flags():godot.NavigationPathQueryParameters3D_PathMetadataFlags;
	/**
		Sets the [RID] of the navigation map this NavigationAgent node should use and also updates the [code]agent[/code] on the NavigationServer.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("set_navigation_map")
	public function set_navigation_map(navigation_map:godot.RID):Void;
	/**
		Returns the [RID] of the navigation map for this NavigationAgent node. This function returns always the map set on the NavigationAgent node and not the map of the abstract agent on the NavigationServer. If the agent map is changed directly with the NavigationServer API the NavigationAgent node will not be aware of the map change. Use [method set_navigation_map] to change the navigation map for the NavigationAgent and also update the agent on the NavigationServer.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2944877500.)
	@:hash_compatibility(null)
	@:nativeName("get_navigation_map")
	public function get_navigation_map():godot.RID;
#if use_properties
	public extern inline function set_target_position(v: godot.Vector3): godot.Vector3 {
		set_target_position_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_target_position")
	@:native("set_target_position")
	public function set_target_position_impl(position:godot.Vector3):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_target_position")
	public function set_target_position(position:godot.Vector3):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_target_position")
	public function get_target_position():godot.Vector3;
#if use_properties
	public extern inline function set_simplify_path(v: Bool): Bool {
		set_simplify_path_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_simplify_path")
	@:native("set_simplify_path")
	public function set_simplify_path_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_simplify_path")
	public function set_simplify_path(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_simplify_path")
	public function get_simplify_path():Bool;
#if use_properties
	public extern inline function set_simplify_epsilon(v: Float): Float {
		set_simplify_epsilon_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_simplify_epsilon")
	@:native("set_simplify_epsilon")
	@:argMeta(0, ":meta"("float"))
	public function set_simplify_epsilon_impl(@:meta("float") epsilon:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_simplify_epsilon")
	@:argMeta(0, ":meta"("float"))
	public function set_simplify_epsilon(@:meta("float") epsilon:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_simplify_epsilon")
	public function get_simplify_epsilon():Float;
#if use_properties
	public extern inline function set_path_return_max_length(v: Float): Float {
		set_path_return_max_length_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_path_return_max_length")
	@:native("set_path_return_max_length")
	@:argMeta(0, ":meta"("float"))
	public function set_path_return_max_length_impl(@:meta("float") length:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_path_return_max_length")
	@:argMeta(0, ":meta"("float"))
	public function set_path_return_max_length(@:meta("float") length:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_path_return_max_length")
	public function get_path_return_max_length():Float;
#if use_properties
	public extern inline function set_path_return_max_radius(v: Float): Float {
		set_path_return_max_radius_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_path_return_max_radius")
	@:native("set_path_return_max_radius")
	@:argMeta(0, ":meta"("float"))
	public function set_path_return_max_radius_impl(@:meta("float") radius:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_path_return_max_radius")
	@:argMeta(0, ":meta"("float"))
	public function set_path_return_max_radius(@:meta("float") radius:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_path_return_max_radius")
	public function get_path_return_max_radius():Float;
#if use_properties
	public extern inline function set_path_search_max_polygons(v: Int): Int {
		set_path_search_max_polygons_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_path_search_max_polygons")
	@:native("set_path_search_max_polygons")
	@:argMeta(0, ":meta"("int32"))
	public function set_path_search_max_polygons_impl(@:meta("int32") max_polygons:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_path_search_max_polygons")
	@:argMeta(0, ":meta"("int32"))
	public function set_path_search_max_polygons(@:meta("int32") max_polygons:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_path_search_max_polygons")
	public function get_path_search_max_polygons():Int;
#if use_properties
	public extern inline function set_path_search_max_distance(v: Float): Float {
		set_path_search_max_distance_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_path_search_max_distance")
	@:native("set_path_search_max_distance")
	@:argMeta(0, ":meta"("float"))
	public function set_path_search_max_distance_impl(@:meta("float") distance:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_path_search_max_distance")
	@:argMeta(0, ":meta"("float"))
	public function set_path_search_max_distance(@:meta("float") distance:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_path_search_max_distance")
	public function get_path_search_max_distance():Float;
	/**
		Returns the length of the currently calculated path. The returned value is [code]0.0[/code], if the path is still calculating or no calculation has been requested yet.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_path_length")
	public function get_path_length():Float;
	/**
		Returns the next position in global coordinates that can be moved to, making sure that there are no static objects in the way. If the agent does not have a navigation path, it will return the position of the agent's parent. The use of this function once every physics frame is required to update the internal path logic of the NavigationAgent.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3783033775.)
	@:hash_compatibility(null)
	@:nativeName("get_next_path_position")
	public function get_next_path_position():godot.Vector3;
	/**
		Replaces the internal velocity in the collision avoidance simulation with [param velocity]. When an agent is teleported to a new position this function should be used in the same frame. If called frequently this function can get agents stuck.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_velocity_forced")
	public function set_velocity_forced(velocity:godot.Vector3):Void;
#if use_properties
	public extern inline function set_velocity(v: godot.Vector3): godot.Vector3 {
		set_velocity_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_velocity")
	@:native("set_velocity")
	public function set_velocity_impl(velocity:godot.Vector3):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3460891852.)
	@:hash_compatibility(null)
	@:nativeName("set_velocity")
	public function set_velocity(velocity:godot.Vector3):Void;

#end
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3783033775.)
	@:hash_compatibility(null)
	@:nativeName("get_velocity")
	public function get_velocity():godot.Vector3;
	/**
		Returns the distance to the target position, using the agent's global position. The user must set [member target_position] in order for this to be accurate.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("distance_to_target")
	public function distance_to_target():Float;
	/**
		Returns the path query result for the path the agent is currently following.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(728825684)
	@:hash_compatibility(null)
	@:nativeName("get_current_navigation_result")
	public function get_current_navigation_result():godot.NavigationPathQueryResult3D;
	/**
		Returns this agent's current path from start to finish in global coordinates. The path only updates when the target position is changed or the agent requires a repath. The path array is not intended to be used in direct path movement as the agent has its own internal path logic that would get corrupted by changing the path array manually. Use the intended [method get_next_path_position] once every physics frame to receive the next path point for the agents movement as this function also updates the internal path logic.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(497664490)
	@:hash_compatibility(null)
	@:nativeName("get_current_navigation_path")
	public function get_current_navigation_path():godot.PackedVector3Array;
	/**
		Returns which index the agent is currently on in the navigation path's [PackedVector3Array].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_current_navigation_path_index")
	public function get_current_navigation_path_index():Int;
	/**
		Returns [code]true[/code] if the agent reached the target, i.e. the agent moved within [member target_desired_distance] of the [member target_position]. It may not always be possible to reach the target but it should always be possible to reach the final position. See [method get_final_position].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_target_reached")
	public function is_target_reached():Bool;
	/**
		Returns [code]true[/code] if [method get_final_position] is within [member target_desired_distance] of the [member target_position].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_target_reachable")
	public function is_target_reachable():Bool;
	/**
		Returns [code]true[/code] if the agent's navigation has finished. If the target is reachable, navigation ends when the target is reached. If the target is unreachable, navigation ends when the last waypoint of the path is reached.
		[b]Note:[/b] While [code]true[/code] prefer to stop calling update functions like [method get_next_path_position]. This avoids jittering the standing agent due to calling repeated path updates.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_navigation_finished")
	public function is_navigation_finished():Bool;
	/**
		Returns the reachable final position of the current navigation path in global coordinates. This position can change if the agent needs to update the navigation path which makes the agent emit the [signal path_changed] signal.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3783033775.)
	@:hash_compatibility(null)
	@:nativeName("get_final_position")
	public function get_final_position():godot.Vector3;
#if use_properties
	public extern inline function set_avoidance_layers(v: Int): Int {
		set_avoidance_layers_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_avoidance_layers")
	@:native("set_avoidance_layers")
	@:argMeta(0, ":meta"("uint32"))
	public function set_avoidance_layers_impl(@:meta("uint32") layers:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_avoidance_layers")
	@:argMeta(0, ":meta"("uint32"))
	public function set_avoidance_layers(@:meta("uint32") layers:Int):Void;

#end
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_avoidance_layers")
	public function get_avoidance_layers():Int;
#if use_properties
	public extern inline function set_avoidance_mask(v: Int): Int {
		set_avoidance_mask_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_avoidance_mask")
	@:native("set_avoidance_mask")
	@:argMeta(0, ":meta"("uint32"))
	public function set_avoidance_mask_impl(@:meta("uint32") mask:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_avoidance_mask")
	@:argMeta(0, ":meta"("uint32"))
	public function set_avoidance_mask(@:meta("uint32") mask:Int):Void;

#end
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_avoidance_mask")
	public function get_avoidance_mask():Int;
	/**
		Based on [param value], enables or disables the specified layer in the [member avoidance_layers] bitmask, given a [param layer_number] between 1 and 32.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_avoidance_layer_value")
	@:argMeta(0, ":meta"("int32"))
	public function set_avoidance_layer_value(@:meta("int32") layer_number:Int, value:Bool):Void;
	/**
		Returns whether or not the specified layer of the [member avoidance_layers] bitmask is enabled, given a [param layer_number] between 1 and 32.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("get_avoidance_layer_value")
	@:argMeta(0, ":meta"("int32"))
	public function get_avoidance_layer_value(@:meta("int32") layer_number:Int):Bool;
	/**
		Based on [param value], enables or disables the specified mask in the [member avoidance_mask] bitmask, given a [param mask_number] between 1 and 32.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_avoidance_mask_value")
	@:argMeta(0, ":meta"("int32"))
	public function set_avoidance_mask_value(@:meta("int32") mask_number:Int, value:Bool):Void;
	/**
		Returns whether or not the specified mask of the [member avoidance_mask] bitmask is enabled, given a [param mask_number] between 1 and 32.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("get_avoidance_mask_value")
	@:argMeta(0, ":meta"("int32"))
	public function get_avoidance_mask_value(@:meta("int32") mask_number:Int):Bool;
#if use_properties
	public extern inline function set_avoidance_priority(v: Float): Float {
		set_avoidance_priority_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_avoidance_priority")
	@:native("set_avoidance_priority")
	@:argMeta(0, ":meta"("float"))
	public function set_avoidance_priority_impl(@:meta("float") priority:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_avoidance_priority")
	@:argMeta(0, ":meta"("float"))
	public function set_avoidance_priority(@:meta("float") priority:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_avoidance_priority")
	public function get_avoidance_priority():Float;
#if use_properties
	public extern inline function set_debug_enabled(v: Bool): Bool {
		set_debug_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_debug_enabled")
	@:native("set_debug_enabled")
	public function set_debug_enabled_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_debug_enabled")
	public function set_debug_enabled(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_debug_enabled")
	public function get_debug_enabled():Bool;
#if use_properties
	public extern inline function set_debug_use_custom(v: Bool): Bool {
		set_debug_use_custom_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_debug_use_custom")
	@:native("set_debug_use_custom")
	public function set_debug_use_custom_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_debug_use_custom")
	public function set_debug_use_custom(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_debug_use_custom")
	public function get_debug_use_custom():Bool;
#if use_properties
	public extern inline function set_debug_path_custom_color(v: godot.Color): godot.Color {
		set_debug_path_custom_color_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2920490490.)
	@:hash_compatibility(null)
	@:nativeName("set_debug_path_custom_color")
	@:native("set_debug_path_custom_color")
	public function set_debug_path_custom_color_impl(color:godot.Color):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2920490490.)
	@:hash_compatibility(null)
	@:nativeName("set_debug_path_custom_color")
	public function set_debug_path_custom_color(color:godot.Color):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3444240500.)
	@:hash_compatibility(null)
	@:nativeName("get_debug_path_custom_color")
	public function get_debug_path_custom_color():godot.Color;
#if use_properties
	public extern inline function set_debug_path_custom_point_size(v: Float): Float {
		set_debug_path_custom_point_size_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_debug_path_custom_point_size")
	@:native("set_debug_path_custom_point_size")
	@:argMeta(0, ":meta"("float"))
	public function set_debug_path_custom_point_size_impl(@:meta("float") point_size:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_debug_path_custom_point_size")
	@:argMeta(0, ":meta"("float"))
	public function set_debug_path_custom_point_size(@:meta("float") point_size:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_debug_path_custom_point_size")
	public function get_debug_path_custom_point_size():Float;
	/**
		Emitted when the agent had to update the loaded path:
		- because path was previously empty.
		- because navigation map has changed.
		- because agent pushed further away from the current path segment than the [member path_max_distance].
	**/
	@:signal
	@:nativeName("path_changed")
	public var path_changed : godot.Signal;
	/**
		Signals that the agent reached the target, i.e. the agent moved within [member target_desired_distance] of the [member target_position]. This signal is emitted only once per loaded path.
		This signal will be emitted just before [signal navigation_finished] when the target is reachable.
		It may not always be possible to reach the target but it should always be possible to reach the final position. See [method get_final_position].
	**/
	@:signal
	@:nativeName("target_reached")
	public var target_reached : godot.Signal;
	/**
		Signal arguments: (details: Dictionary)
		
		Signals that the agent reached a waypoint. Emitted when the agent moves within [member path_desired_distance] of the next position of the path.
		The details dictionary may contain the following keys depending on the value of [member path_metadata_flags]:
		- [code]position[/code]: The position of the waypoint that was reached.
		- [code]type[/code]: The type of navigation primitive (region or link) that contains this waypoint.
		- [code]rid[/code]: The [RID] of the containing navigation primitive (region or link).
		- [code]owner[/code]: The object which manages the containing navigation primitive (region or link).
	**/
	@:signal
	@:nativeName("waypoint_reached")
	@:signal_arg(0, "details", "Dictionary")
	public var waypoint_reached : godot.Signal;
	/**
		Signal arguments: (details: Dictionary)
		
		Signals that the agent reached a navigation link. Emitted when the agent moves within [member path_desired_distance] of the next position of the path when that position is a navigation link.
		The details dictionary may contain the following keys depending on the value of [member path_metadata_flags]:
		- [code]position[/code]: The start position of the link that was reached.
		- [code]type[/code]: Always [constant NavigationPathQueryResult3D.PATH_SEGMENT_TYPE_LINK].
		- [code]rid[/code]: The [RID] of the link.
		- [code]owner[/code]: The object which manages the link (usually [NavigationLink3D]).
		- [code]link_entry_position[/code]: If [code]owner[/code] is available and the owner is a [NavigationLink3D], it will contain the global position of the link's point the agent is entering.
		- [code]link_exit_position[/code]: If [code]owner[/code] is available and the owner is a [NavigationLink3D], it will contain the global position of the link's point which the agent is exiting.
	**/
	@:signal
	@:nativeName("link_reached")
	@:signal_arg(0, "details", "Dictionary")
	public var link_reached : godot.Signal;
	/**
		Signals that the agent's navigation has finished. If the target is reachable, navigation ends when the target is reached. If the target is unreachable, navigation ends when the last waypoint of the path is reached. This signal is emitted only once per loaded path.
		This signal will be emitted just after [signal target_reached] when the target is reachable.
	**/
	@:signal
	@:nativeName("navigation_finished")
	public var navigation_finished : godot.Signal;
	/**
		Signal arguments: (safe_velocity: Vector3)
		
		Notifies when the collision avoidance velocity is calculated. Emitted every update as long as [member avoidance_enabled] is [code]true[/code] and the agent has a navigation map.
	**/
	@:signal
	@:nativeName("velocity_computed")
	@:signal_arg(0, "safe_velocity", "Vector3")
	public var velocity_computed : godot.Signal;
}