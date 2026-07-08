/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A [SkeletonProfile] as a preset that is optimized for the human form. This exists for standardization, so all parameters are read-only.
	A humanoid skeleton profile contains 56 bones divided into 4 groups: [code]"Body"[/code], [code]"Face"[/code], [code]"LeftHand"[/code], and [code]"RightHand"[/code]. It is structured as follows:
	[codeblock lang=text]
	Root
	└─ Hips
	    ├─ LeftUpperLeg
	    │  └─ LeftLowerLeg
	    │     └─ LeftFoot
	    │        └─ LeftToes
	    ├─ RightUpperLeg
	    │  └─ RightLowerLeg
	    │     └─ RightFoot
	    │        └─ RightToes
	    └─ Spine
	        └─ Chest
	            └─ UpperChest
	                ├─ Neck
	                │   └─ Head
	                │       ├─ Jaw
	                │       ├─ LeftEye
	                │       └─ RightEye
	                ├─ LeftShoulder
	                │  └─ LeftUpperArm
	                │     └─ LeftLowerArm
	                │        └─ LeftHand
	                │           ├─ LeftThumbMetacarpal
	                │           │  └─ LeftThumbProximal
	                │           │    └─ LeftThumbDistal
	                │           ├─ LeftIndexProximal
	                │           │  └─ LeftIndexIntermediate
	                │           │    └─ LeftIndexDistal
	                │           ├─ LeftMiddleProximal
	                │           │  └─ LeftMiddleIntermediate
	                │           │    └─ LeftMiddleDistal
	                │           ├─ LeftRingProximal
	                │           │  └─ LeftRingIntermediate
	                │           │    └─ LeftRingDistal
	                │           └─ LeftLittleProximal
	                │              └─ LeftLittleIntermediate
	                │                └─ LeftLittleDistal
	                └─ RightShoulder
	                   └─ RightUpperArm
	                      └─ RightLowerArm
	                         └─ RightHand
	                            ├─ RightThumbMetacarpal
	                            │  └─ RightThumbProximal
	                            │     └─ RightThumbDistal
	                            ├─ RightIndexProximal
	                            │  └─ RightIndexIntermediate
	                            │     └─ RightIndexDistal
	                            ├─ RightMiddleProximal
	                            │  └─ RightMiddleIntermediate
	                            │     └─ RightMiddleDistal
	                            ├─ RightRingProximal
	                            │  └─ RightRingIntermediate
	                            │     └─ RightRingDistal
	                            └─ RightLittleProximal
	                               └─ RightLittleIntermediate
	                                 └─ RightLittleDistal
	[/codeblock]
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class SkeletonProfileHumanoid extends godot.SkeletonProfile {
	public function new();
}