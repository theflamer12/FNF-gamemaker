/// @self
/// @description				Function used for moving a value to the target
/// @param {Real} val			The value to use
/// @param {Real} target		The target that the value will reach
/// @param {Real} steps			The amount of steps the value will move towards the target
/// @returns {Real}
function math_approach(val, target, steps) 
{
	// Moves from start, to end at the rate of step.
	if(val < target)
		return min(val + steps, target);
	else
		return max(val - steps, target);
}

/// @self
/// @description				Function used for wrapping a value
/// @param {Real} val			The value used for wrapping
/// @param {Real} min			The minimum wrapping value
/// @param {Real} max			The maximum wrapping value
/// @returns {Real}
function math_wrap(val, minimum, maximum)
{
	if(val < minimum)
		return maximum;	
	
	if(val > maximum)
		return minimum;
	
	return val;
}
