if(instance_exists(obj_boss1))
{
	gun();
}
else
{
	instance_destroy();
}


image_yscale = lerp(image_yscale,1,.1);