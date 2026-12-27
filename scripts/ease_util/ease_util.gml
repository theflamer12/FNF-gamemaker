function ease_out_expo(val)
{
	return val == 1 ? 1 : 1 - power(2, -10 * val);
}