if(instance_exists(obj_boss2))
{
	gun();
}
else
{
	instance_destroy();
}


image_yscale = lerp(image_yscale,1,.1);