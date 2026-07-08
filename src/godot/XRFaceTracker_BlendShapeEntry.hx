/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("XRFaceTracker.BlendShapeEntry") #end @:is_bitfield(false) extern enum XRFaceTracker_BlendShapeEntry {
	/**
		Right eye looks outwards.
	**/
	FT_EYE_LOOK_OUT_RIGHT();
	/**
		Right eye looks inwards.
	**/
	FT_EYE_LOOK_IN_RIGHT();
	/**
		Right eye looks upwards.
	**/
	FT_EYE_LOOK_UP_RIGHT();
	/**
		Right eye looks downwards.
	**/
	FT_EYE_LOOK_DOWN_RIGHT();
	/**
		Left eye looks outwards.
	**/
	FT_EYE_LOOK_OUT_LEFT();
	/**
		Left eye looks inwards.
	**/
	FT_EYE_LOOK_IN_LEFT();
	/**
		Left eye looks upwards.
	**/
	FT_EYE_LOOK_UP_LEFT();
	/**
		Left eye looks downwards.
	**/
	FT_EYE_LOOK_DOWN_LEFT();
	/**
		Closes the right eyelid.
	**/
	FT_EYE_CLOSED_RIGHT();
	/**
		Closes the left eyelid.
	**/
	FT_EYE_CLOSED_LEFT();
	/**
		Squeezes the right eye socket muscles.
	**/
	FT_EYE_SQUINT_RIGHT();
	/**
		Squeezes the left eye socket muscles.
	**/
	FT_EYE_SQUINT_LEFT();
	/**
		Right eyelid widens beyond relaxed.
	**/
	FT_EYE_WIDE_RIGHT();
	/**
		Left eyelid widens beyond relaxed.
	**/
	FT_EYE_WIDE_LEFT();
	/**
		Dilates the right eye pupil.
	**/
	FT_EYE_DILATION_RIGHT();
	/**
		Dilates the left eye pupil.
	**/
	FT_EYE_DILATION_LEFT();
	/**
		Constricts the right eye pupil.
	**/
	FT_EYE_CONSTRICT_RIGHT();
	/**
		Constricts the left eye pupil.
	**/
	FT_EYE_CONSTRICT_LEFT();
	/**
		Right eyebrow pinches in.
	**/
	FT_BROW_PINCH_RIGHT();
	/**
		Left eyebrow pinches in.
	**/
	FT_BROW_PINCH_LEFT();
	/**
		Outer right eyebrow pulls down.
	**/
	FT_BROW_LOWERER_RIGHT();
	/**
		Outer left eyebrow pulls down.
	**/
	FT_BROW_LOWERER_LEFT();
	/**
		Inner right eyebrow pulls up.
	**/
	FT_BROW_INNER_UP_RIGHT();
	/**
		Inner left eyebrow pulls up.
	**/
	FT_BROW_INNER_UP_LEFT();
	/**
		Outer right eyebrow pulls up.
	**/
	FT_BROW_OUTER_UP_RIGHT();
	/**
		Outer left eyebrow pulls up.
	**/
	FT_BROW_OUTER_UP_LEFT();
	/**
		Right side face sneers.
	**/
	FT_NOSE_SNEER_RIGHT();
	/**
		Left side face sneers.
	**/
	FT_NOSE_SNEER_LEFT();
	/**
		Right side nose canal dilates.
	**/
	FT_NASAL_DILATION_RIGHT();
	/**
		Left side nose canal dilates.
	**/
	FT_NASAL_DILATION_LEFT();
	/**
		Right side nose canal constricts.
	**/
	FT_NASAL_CONSTRICT_RIGHT();
	/**
		Left side nose canal constricts.
	**/
	FT_NASAL_CONSTRICT_LEFT();
	/**
		Raises the right side cheek.
	**/
	FT_CHEEK_SQUINT_RIGHT();
	/**
		Raises the left side cheek.
	**/
	FT_CHEEK_SQUINT_LEFT();
	/**
		Puffs the right side cheek.
	**/
	FT_CHEEK_PUFF_RIGHT();
	/**
		Puffs the left side cheek.
	**/
	FT_CHEEK_PUFF_LEFT();
	/**
		Sucks in the right side cheek.
	**/
	FT_CHEEK_SUCK_RIGHT();
	/**
		Sucks in the left side cheek.
	**/
	FT_CHEEK_SUCK_LEFT();
	/**
		Opens jawbone.
	**/
	FT_JAW_OPEN();
	/**
		Closes the mouth.
	**/
	FT_MOUTH_CLOSED();
	/**
		Pushes jawbone right.
	**/
	FT_JAW_RIGHT();
	/**
		Pushes jawbone left.
	**/
	FT_JAW_LEFT();
	/**
		Pushes jawbone forward.
	**/
	FT_JAW_FORWARD();
	/**
		Pushes jawbone backward.
	**/
	FT_JAW_BACKWARD();
	/**
		Flexes jaw muscles.
	**/
	FT_JAW_CLENCH();
	/**
		Raises the jawbone.
	**/
	FT_JAW_MANDIBLE_RAISE();
	/**
		Upper right lip part tucks in the mouth.
	**/
	FT_LIP_SUCK_UPPER_RIGHT();
	/**
		Upper left lip part tucks in the mouth.
	**/
	FT_LIP_SUCK_UPPER_LEFT();
	/**
		Lower right lip part tucks in the mouth.
	**/
	FT_LIP_SUCK_LOWER_RIGHT();
	/**
		Lower left lip part tucks in the mouth.
	**/
	FT_LIP_SUCK_LOWER_LEFT();
	/**
		Right lip corner folds into the mouth.
	**/
	FT_LIP_SUCK_CORNER_RIGHT();
	/**
		Left lip corner folds into the mouth.
	**/
	FT_LIP_SUCK_CORNER_LEFT();
	/**
		Upper right lip part pushes into a funnel.
	**/
	FT_LIP_FUNNEL_UPPER_RIGHT();
	/**
		Upper left lip part pushes into a funnel.
	**/
	FT_LIP_FUNNEL_UPPER_LEFT();
	/**
		Lower right lip part pushes into a funnel.
	**/
	FT_LIP_FUNNEL_LOWER_RIGHT();
	/**
		Lower left lip part pushes into a funnel.
	**/
	FT_LIP_FUNNEL_LOWER_LEFT();
	/**
		Upper right lip part pushes outwards.
	**/
	FT_LIP_PUCKER_UPPER_RIGHT();
	/**
		Upper left lip part pushes outwards.
	**/
	FT_LIP_PUCKER_UPPER_LEFT();
	/**
		Lower right lip part pushes outwards.
	**/
	FT_LIP_PUCKER_LOWER_RIGHT();
	/**
		Lower left lip part pushes outwards.
	**/
	FT_LIP_PUCKER_LOWER_LEFT();
	/**
		Upper right part of the lip pulls up.
	**/
	FT_MOUTH_UPPER_UP_RIGHT();
	/**
		Upper left part of the lip pulls up.
	**/
	FT_MOUTH_UPPER_UP_LEFT();
	/**
		Lower right part of the lip pulls up.
	**/
	FT_MOUTH_LOWER_DOWN_RIGHT();
	/**
		Lower left part of the lip pulls up.
	**/
	FT_MOUTH_LOWER_DOWN_LEFT();
	/**
		Upper right lip part pushes in the cheek.
	**/
	FT_MOUTH_UPPER_DEEPEN_RIGHT();
	/**
		Upper left lip part pushes in the cheek.
	**/
	FT_MOUTH_UPPER_DEEPEN_LEFT();
	/**
		Moves upper lip right.
	**/
	FT_MOUTH_UPPER_RIGHT();
	/**
		Moves upper lip left.
	**/
	FT_MOUTH_UPPER_LEFT();
	/**
		Moves lower lip right.
	**/
	FT_MOUTH_LOWER_RIGHT();
	/**
		Moves lower lip left.
	**/
	FT_MOUTH_LOWER_LEFT();
	/**
		Right lip corner pulls diagonally up and out.
	**/
	FT_MOUTH_CORNER_PULL_RIGHT();
	/**
		Left lip corner pulls diagonally up and out.
	**/
	FT_MOUTH_CORNER_PULL_LEFT();
	/**
		Right corner lip slants up.
	**/
	FT_MOUTH_CORNER_SLANT_RIGHT();
	/**
		Left corner lip slants up.
	**/
	FT_MOUTH_CORNER_SLANT_LEFT();
	/**
		Right corner lip pulls down.
	**/
	FT_MOUTH_FROWN_RIGHT();
	/**
		Left corner lip pulls down.
	**/
	FT_MOUTH_FROWN_LEFT();
	/**
		Mouth corner lip pulls out and down.
	**/
	FT_MOUTH_STRETCH_RIGHT();
	/**
		Mouth corner lip pulls out and down.
	**/
	FT_MOUTH_STRETCH_LEFT();
	/**
		Right lip corner is pushed backwards.
	**/
	FT_MOUTH_DIMPLE_RIGHT();
	/**
		Left lip corner is pushed backwards.
	**/
	FT_MOUTH_DIMPLE_LEFT();
	/**
		Raises and slightly pushes out the upper mouth.
	**/
	FT_MOUTH_RAISER_UPPER();
	/**
		Raises and slightly pushes out the lower mouth.
	**/
	FT_MOUTH_RAISER_LOWER();
	/**
		Right side lips press and flatten together vertically.
	**/
	FT_MOUTH_PRESS_RIGHT();
	/**
		Left side lips press and flatten together vertically.
	**/
	FT_MOUTH_PRESS_LEFT();
	/**
		Right side lips squeeze together horizontally.
	**/
	FT_MOUTH_TIGHTENER_RIGHT();
	/**
		Left side lips squeeze together horizontally.
	**/
	FT_MOUTH_TIGHTENER_LEFT();
	/**
		Tongue visibly sticks out of the mouth.
	**/
	FT_TONGUE_OUT();
	/**
		Tongue points upwards.
	**/
	FT_TONGUE_UP();
	/**
		Tongue points downwards.
	**/
	FT_TONGUE_DOWN();
	/**
		Tongue points right.
	**/
	FT_TONGUE_RIGHT();
	/**
		Tongue points left.
	**/
	FT_TONGUE_LEFT();
	/**
		Sides of the tongue funnel, creating a roll.
	**/
	FT_TONGUE_ROLL();
	/**
		Tongue arches up then down inside the mouth.
	**/
	FT_TONGUE_BLEND_DOWN();
	/**
		Tongue arches down then up inside the mouth.
	**/
	FT_TONGUE_CURL_UP();
	/**
		Tongue squishes together and thickens.
	**/
	FT_TONGUE_SQUISH();
	/**
		Tongue flattens and thins out.
	**/
	FT_TONGUE_FLAT();
	/**
		Tongue tip rotates clockwise, with the rest following gradually.
	**/
	FT_TONGUE_TWIST_RIGHT();
	/**
		Tongue tip rotates counter-clockwise, with the rest following gradually.
	**/
	FT_TONGUE_TWIST_LEFT();
	/**
		Inner mouth throat closes.
	**/
	FT_SOFT_PALATE_CLOSE();
	/**
		The Adam's apple visibly swallows.
	**/
	FT_THROAT_SWALLOW();
	/**
		Right side neck visibly flexes.
	**/
	FT_NECK_FLEX_RIGHT();
	/**
		Left side neck visibly flexes.
	**/
	FT_NECK_FLEX_LEFT();
	/**
		Closes both eye lids.
	**/
	FT_EYE_CLOSED();
	/**
		Widens both eye lids.
	**/
	FT_EYE_WIDE();
	/**
		Squints both eye lids.
	**/
	FT_EYE_SQUINT();
	/**
		Dilates both pupils.
	**/
	FT_EYE_DILATION();
	/**
		Constricts both pupils.
	**/
	FT_EYE_CONSTRICT();
	/**
		Pulls the right eyebrow down and in.
	**/
	FT_BROW_DOWN_RIGHT();
	/**
		Pulls the left eyebrow down and in.
	**/
	FT_BROW_DOWN_LEFT();
	/**
		Pulls both eyebrows down and in.
	**/
	FT_BROW_DOWN();
	/**
		Right brow appears worried.
	**/
	FT_BROW_UP_RIGHT();
	/**
		Left brow appears worried.
	**/
	FT_BROW_UP_LEFT();
	/**
		Both brows appear worried.
	**/
	FT_BROW_UP();
	/**
		Entire face sneers.
	**/
	FT_NOSE_SNEER();
	/**
		Both nose canals dilate.
	**/
	FT_NASAL_DILATION();
	/**
		Both nose canals constrict.
	**/
	FT_NASAL_CONSTRICT();
	/**
		Puffs both cheeks.
	**/
	FT_CHEEK_PUFF();
	/**
		Sucks in both cheeks.
	**/
	FT_CHEEK_SUCK();
	/**
		Raises both cheeks.
	**/
	FT_CHEEK_SQUINT();
	/**
		Tucks in the upper lips.
	**/
	FT_LIP_SUCK_UPPER();
	/**
		Tucks in the lower lips.
	**/
	FT_LIP_SUCK_LOWER();
	/**
		Tucks in both lips.
	**/
	FT_LIP_SUCK();
	/**
		Funnels in the upper lips.
	**/
	FT_LIP_FUNNEL_UPPER();
	/**
		Funnels in the lower lips.
	**/
	FT_LIP_FUNNEL_LOWER();
	/**
		Funnels in both lips.
	**/
	FT_LIP_FUNNEL();
	/**
		Upper lip part pushes outwards.
	**/
	FT_LIP_PUCKER_UPPER();
	/**
		Lower lip part pushes outwards.
	**/
	FT_LIP_PUCKER_LOWER();
	/**
		Lips push outwards.
	**/
	FT_LIP_PUCKER();
	/**
		Raises the upper lips.
	**/
	FT_MOUTH_UPPER_UP();
	/**
		Lowers the lower lips.
	**/
	FT_MOUTH_LOWER_DOWN();
	/**
		Mouth opens, revealing teeth.
	**/
	FT_MOUTH_OPEN();
	/**
		Moves mouth right.
	**/
	FT_MOUTH_RIGHT();
	/**
		Moves mouth left.
	**/
	FT_MOUTH_LEFT();
	/**
		Right side of the mouth smiles.
	**/
	FT_MOUTH_SMILE_RIGHT();
	/**
		Left side of the mouth smiles.
	**/
	FT_MOUTH_SMILE_LEFT();
	/**
		Mouth expresses a smile.
	**/
	FT_MOUTH_SMILE();
	/**
		Right side of the mouth expresses sadness.
	**/
	FT_MOUTH_SAD_RIGHT();
	/**
		Left side of the mouth expresses sadness.
	**/
	FT_MOUTH_SAD_LEFT();
	/**
		Mouth expresses sadness.
	**/
	FT_MOUTH_SAD();
	/**
		Mouth stretches.
	**/
	FT_MOUTH_STRETCH();
	/**
		Lip corners dimple.
	**/
	FT_MOUTH_DIMPLE();
	/**
		Mouth tightens.
	**/
	FT_MOUTH_TIGHTENER();
	/**
		Mouth presses together.
	**/
	FT_MOUTH_PRESS();
	/**
		Represents the size of the [enum BlendShapeEntry] enum.
	**/
	FT_MAX();
}