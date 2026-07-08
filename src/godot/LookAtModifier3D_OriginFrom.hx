/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("LookAtModifier3D.OriginFrom") #end @:is_bitfield(false) extern enum LookAtModifier3D_OriginFrom {
	/**
		The bone rest position of the bone specified in [member bone] is used as origin.
	**/
	ORIGIN_FROM_SELF();
	/**
		The bone global pose position of the bone specified in [member origin_bone] is used as origin.
		[b]Note:[/b] It is recommended that you select only the parent bone unless you are familiar with the bone processing process. The specified bone pose at the time the [LookAtModifier3D] is processed is used as a reference. In other words, if you specify a child bone and the [LookAtModifier3D] causes the child bone to move, the rendered result and direction will not match.
	**/
	ORIGIN_FROM_SPECIFIC_BONE();
	/**
		The global position of the [Node3D] specified in [member origin_external_node] is used as origin.
		[b]Note:[/b] Same as [constant ORIGIN_FROM_SPECIFIC_BONE], when specifying a [BoneAttachment3D] with a child bone assigned, the rendered result and direction will not match.
	**/
	ORIGIN_FROM_EXTERNAL_NODE();
}