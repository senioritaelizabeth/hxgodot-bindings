/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("XRBodyTracker.Joint") #end @:is_bitfield(false) extern enum XRBodyTracker_Joint {
	/**
		Root joint.
	**/
	JOINT_ROOT();
	/**
		Hips joint.
	**/
	JOINT_HIPS();
	/**
		Spine joint.
	**/
	JOINT_SPINE();
	/**
		Chest joint.
	**/
	JOINT_CHEST();
	/**
		Upper chest joint.
	**/
	JOINT_UPPER_CHEST();
	/**
		Neck joint.
	**/
	JOINT_NECK();
	/**
		Head joint.
	**/
	JOINT_HEAD();
	/**
		Head tip joint.
	**/
	JOINT_HEAD_TIP();
	/**
		Left shoulder joint.
	**/
	JOINT_LEFT_SHOULDER();
	/**
		Left upper arm joint.
	**/
	JOINT_LEFT_UPPER_ARM();
	/**
		Left lower arm joint.
	**/
	JOINT_LEFT_LOWER_ARM();
	/**
		Right shoulder joint.
	**/
	JOINT_RIGHT_SHOULDER();
	/**
		Right upper arm joint.
	**/
	JOINT_RIGHT_UPPER_ARM();
	/**
		Right lower arm joint.
	**/
	JOINT_RIGHT_LOWER_ARM();
	/**
		Left upper leg joint.
	**/
	JOINT_LEFT_UPPER_LEG();
	/**
		Left lower leg joint.
	**/
	JOINT_LEFT_LOWER_LEG();
	/**
		Left foot joint.
	**/
	JOINT_LEFT_FOOT();
	/**
		Left toes joint.
	**/
	JOINT_LEFT_TOES();
	/**
		Right upper leg joint.
	**/
	JOINT_RIGHT_UPPER_LEG();
	/**
		Right lower leg joint.
	**/
	JOINT_RIGHT_LOWER_LEG();
	/**
		Right foot joint.
	**/
	JOINT_RIGHT_FOOT();
	/**
		Right toes joint.
	**/
	JOINT_RIGHT_TOES();
	/**
		Left hand joint.
	**/
	JOINT_LEFT_HAND();
	/**
		Left palm joint.
	**/
	JOINT_LEFT_PALM();
	/**
		Left wrist joint.
	**/
	JOINT_LEFT_WRIST();
	/**
		Left thumb metacarpal joint.
	**/
	JOINT_LEFT_THUMB_METACARPAL();
	/**
		Left thumb phalanx proximal joint.
	**/
	JOINT_LEFT_THUMB_PHALANX_PROXIMAL();
	/**
		Left thumb phalanx distal joint.
	**/
	JOINT_LEFT_THUMB_PHALANX_DISTAL();
	/**
		Left thumb tip joint.
	**/
	JOINT_LEFT_THUMB_TIP();
	/**
		Left index finger metacarpal joint.
	**/
	JOINT_LEFT_INDEX_FINGER_METACARPAL();
	/**
		Left index finger phalanx proximal joint.
	**/
	JOINT_LEFT_INDEX_FINGER_PHALANX_PROXIMAL();
	/**
		Left index finger phalanx intermediate joint.
	**/
	JOINT_LEFT_INDEX_FINGER_PHALANX_INTERMEDIATE();
	/**
		Left index finger phalanx distal joint.
	**/
	JOINT_LEFT_INDEX_FINGER_PHALANX_DISTAL();
	/**
		Left index finger tip joint.
	**/
	JOINT_LEFT_INDEX_FINGER_TIP();
	/**
		Left middle finger metacarpal joint.
	**/
	JOINT_LEFT_MIDDLE_FINGER_METACARPAL();
	/**
		Left middle finger phalanx proximal joint.
	**/
	JOINT_LEFT_MIDDLE_FINGER_PHALANX_PROXIMAL();
	/**
		Left middle finger phalanx intermediate joint.
	**/
	JOINT_LEFT_MIDDLE_FINGER_PHALANX_INTERMEDIATE();
	/**
		Left middle finger phalanx distal joint.
	**/
	JOINT_LEFT_MIDDLE_FINGER_PHALANX_DISTAL();
	/**
		Left middle finger tip joint.
	**/
	JOINT_LEFT_MIDDLE_FINGER_TIP();
	/**
		Left ring finger metacarpal joint.
	**/
	JOINT_LEFT_RING_FINGER_METACARPAL();
	/**
		Left ring finger phalanx proximal joint.
	**/
	JOINT_LEFT_RING_FINGER_PHALANX_PROXIMAL();
	/**
		Left ring finger phalanx intermediate joint.
	**/
	JOINT_LEFT_RING_FINGER_PHALANX_INTERMEDIATE();
	/**
		Left ring finger phalanx distal joint.
	**/
	JOINT_LEFT_RING_FINGER_PHALANX_DISTAL();
	/**
		Left ring finger tip joint.
	**/
	JOINT_LEFT_RING_FINGER_TIP();
	/**
		Left pinky finger metacarpal joint.
	**/
	JOINT_LEFT_PINKY_FINGER_METACARPAL();
	/**
		Left pinky finger phalanx proximal joint.
	**/
	JOINT_LEFT_PINKY_FINGER_PHALANX_PROXIMAL();
	/**
		Left pinky finger phalanx intermediate joint.
	**/
	JOINT_LEFT_PINKY_FINGER_PHALANX_INTERMEDIATE();
	/**
		Left pinky finger phalanx distal joint.
	**/
	JOINT_LEFT_PINKY_FINGER_PHALANX_DISTAL();
	/**
		Left pinky finger tip joint.
	**/
	JOINT_LEFT_PINKY_FINGER_TIP();
	/**
		Right hand joint.
	**/
	JOINT_RIGHT_HAND();
	/**
		Right palm joint.
	**/
	JOINT_RIGHT_PALM();
	/**
		Right wrist joint.
	**/
	JOINT_RIGHT_WRIST();
	/**
		Right thumb metacarpal joint.
	**/
	JOINT_RIGHT_THUMB_METACARPAL();
	/**
		Right thumb phalanx proximal joint.
	**/
	JOINT_RIGHT_THUMB_PHALANX_PROXIMAL();
	/**
		Right thumb phalanx distal joint.
	**/
	JOINT_RIGHT_THUMB_PHALANX_DISTAL();
	/**
		Right thumb tip joint.
	**/
	JOINT_RIGHT_THUMB_TIP();
	/**
		Right index finger metacarpal joint.
	**/
	JOINT_RIGHT_INDEX_FINGER_METACARPAL();
	/**
		Right index finger phalanx proximal joint.
	**/
	JOINT_RIGHT_INDEX_FINGER_PHALANX_PROXIMAL();
	/**
		Right index finger phalanx intermediate joint.
	**/
	JOINT_RIGHT_INDEX_FINGER_PHALANX_INTERMEDIATE();
	/**
		Right index finger phalanx distal joint.
	**/
	JOINT_RIGHT_INDEX_FINGER_PHALANX_DISTAL();
	/**
		Right index finger tip joint.
	**/
	JOINT_RIGHT_INDEX_FINGER_TIP();
	/**
		Right middle finger metacarpal joint.
	**/
	JOINT_RIGHT_MIDDLE_FINGER_METACARPAL();
	/**
		Right middle finger phalanx proximal joint.
	**/
	JOINT_RIGHT_MIDDLE_FINGER_PHALANX_PROXIMAL();
	/**
		Right middle finger phalanx intermediate joint.
	**/
	JOINT_RIGHT_MIDDLE_FINGER_PHALANX_INTERMEDIATE();
	/**
		Right middle finger phalanx distal joint.
	**/
	JOINT_RIGHT_MIDDLE_FINGER_PHALANX_DISTAL();
	/**
		Right middle finger tip joint.
	**/
	JOINT_RIGHT_MIDDLE_FINGER_TIP();
	/**
		Right ring finger metacarpal joint.
	**/
	JOINT_RIGHT_RING_FINGER_METACARPAL();
	/**
		Right ring finger phalanx proximal joint.
	**/
	JOINT_RIGHT_RING_FINGER_PHALANX_PROXIMAL();
	/**
		Right ring finger phalanx intermediate joint.
	**/
	JOINT_RIGHT_RING_FINGER_PHALANX_INTERMEDIATE();
	/**
		Right ring finger phalanx distal joint.
	**/
	JOINT_RIGHT_RING_FINGER_PHALANX_DISTAL();
	/**
		Right ring finger tip joint.
	**/
	JOINT_RIGHT_RING_FINGER_TIP();
	/**
		Right pinky finger metacarpal joint.
	**/
	JOINT_RIGHT_PINKY_FINGER_METACARPAL();
	/**
		Right pinky finger phalanx proximal joint.
	**/
	JOINT_RIGHT_PINKY_FINGER_PHALANX_PROXIMAL();
	/**
		Right pinky finger phalanx intermediate joint.
	**/
	JOINT_RIGHT_PINKY_FINGER_PHALANX_INTERMEDIATE();
	/**
		Right pinky finger phalanx distal joint.
	**/
	JOINT_RIGHT_PINKY_FINGER_PHALANX_DISTAL();
	/**
		Right pinky finger tip joint.
	**/
	JOINT_RIGHT_PINKY_FINGER_TIP();
	/**
		Lower chest joint.
	**/
	JOINT_LOWER_CHEST();
	/**
		Left scapula joint.
	**/
	JOINT_LEFT_SCAPULA();
	/**
		Left wrist twist joint.
	**/
	JOINT_LEFT_WRIST_TWIST();
	/**
		Right scapula joint.
	**/
	JOINT_RIGHT_SCAPULA();
	/**
		Right wrist twist joint.
	**/
	JOINT_RIGHT_WRIST_TWIST();
	/**
		Left foot twist joint.
	**/
	JOINT_LEFT_FOOT_TWIST();
	/**
		Left heel joint.
	**/
	JOINT_LEFT_HEEL();
	/**
		Left middle foot joint.
	**/
	JOINT_LEFT_MIDDLE_FOOT();
	/**
		Right foot twist joint.
	**/
	JOINT_RIGHT_FOOT_TWIST();
	/**
		Right heel joint.
	**/
	JOINT_RIGHT_HEEL();
	/**
		Right middle foot joint.
	**/
	JOINT_RIGHT_MIDDLE_FOOT();
	/**
		Represents the size of the [enum Joint] enum.
	**/
	JOINT_MAX();
}