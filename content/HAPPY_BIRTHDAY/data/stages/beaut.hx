function onCreatePost()
{
	var overlayColor = [0.0, 0.0, 0.0, 1.0];
	var satinColor = [0.6, 0.6, 0.0, 0.5];
	var innerShadowColor = [1.0, 1.0, 1.0, 0.07];
	var innerShadowDistance = 25;
	var layernumbers = 9.0;
	var layerseparation = 1.3;
	
	var shaderBF = newShader('RTXLighting');
	shaderBF.setFloatArray('overlayColor', overlayColor);
	shaderBF.setFloatArray('satinColor', satinColor);
	shaderBF.setFloatArray('innerShadowColor', innerShadowColor);
	shaderBF.setFloat('layernumbers', layernumbers);
	shaderBF.setFloat('layerseparation', layerseparation);
	shaderBF.setFloat('innerShadowDistance', innerShadowDistance);
	shaderBF.setFloat('innerShadowAngle', -110 * (Math.PI / 180));
	if (game.boyfriend.animateAtlas != null) game.boyfriend.animateAtlas.useRenderTexture = true;
	game.boyfriend.shader = shaderBF;
	
	var shaderDad = newShader('RTXLighting');
	shaderDad.setFloatArray('overlayColor', overlayColor);
	shaderDad.setFloatArray('satinColor', satinColor);
	shaderDad.setFloatArray('innerShadowColor', innerShadowColor);
	shaderDad.setFloat('layernumbers', layernumbers);
	shaderDad.setFloat('layerseparation', layerseparation);
	shaderDad.setFloat('innerShadowDistance', innerShadowDistance);
	shaderDad.setFloat('innerShadowAngle', -70 * (Math.PI / 180));
	if (game.dad.animateAtlas != null) game.dad.animateAtlas.useRenderTexture = true;
	game.dad.shader = shaderDad;
}
