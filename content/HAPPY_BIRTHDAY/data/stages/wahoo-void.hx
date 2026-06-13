import funkin.objects.Bopper;

var stagePrefix = 'stages/wahoo-void/';
var curVariant:String = '';

// SPRITES
var wavy:FlxSprite;
var platform:FlxSprite;
var ethan:Bopper;
var mare:Bopper;
var bando:Bopper;

// OFFSETS
var ethanOffsets:Map<String, Array<Float>> = ["idle" => [0, 0], "2d" => [270, 160], "old" => [0, -130], "ew" => [200, 160]];

var mareOffsets:Map<String, Array<Float>> = [
	"idle" => [0, 0],
	"2d" => [-250, -300],
	"old" => [-250, -300],
	"ew" => [-20, -50]
];

var bandoOffsets:Map<String, Array<Float>> = [
	"idle" => [0, 0],
	"2d" => [-300, -300],
	"old" => [-230, -340],
	"ew" => [-10, -120]
];

// SCALES
var ethanScales:Map<String, Float> = ["idle" => 0.8, "2d" => 0.7, "old" => 1.3, "ew" => 0.75];
var mareScales:Map<String, Float> = ["idle" => 0.8, "2d" => 1.05, "old" => 1.2, "ew" => 0.7];
var bandoScales:Map<String, Float> = ["idle" => 0.8, "2d" => 1.05, "old" => 1.2, "ew" => 0.8];

// SHADER
var shader = null;

function onCreatePost()
{
	// preloading
	Paths.image(stagePrefix + 'waoo-threedee-stage');
	Paths.image(stagePrefix + 'waoo-threedee-stage-2d');
	Paths.image(stagePrefix + 'waoo-threedee-stage-old');
	Paths.image(stagePrefix + 'waoo-threedee-stage-ew');
	Paths.image(stagePrefix + 'waoo-threedee-stage-invert');
	Paths.image(stagePrefix + 'wahoo-world-ground');
	Paths.image(stagePrefix + 'wahoo-world-ground-2d');
	Paths.image(stagePrefix + 'wahoo-world-ground-old');
	Paths.image(stagePrefix + 'wahoo-world-ground-ew');
	Paths.image(stagePrefix + 'wahoo-world-ground-invert');
	
	shader = newShader('glitchShader');
	shader.setFloat('uSpeed', 2);
	shader.setFloat('uWaveAmplitude', 0.2);
	shader.setFloat('uFrequency', 5);
	shader.setBool('uEnabled', true);
	
	wavy = new FlxSprite().loadGraphic(Paths.image(stagePrefix + 'waoo-threedee-stage'));
	wavy.x = -900;
	wavy.y = 650;
	wavy.setScale(1.4, 1.4);
	wavy.shader = shader;
	wavy.zIndex = 1;
	add(wavy);
	
	ethan = new Bopper(-200, 500, 2).setFrames(Paths.getSparrowAtlas('stages/fellers/ehan-sheet'));
	ethan.animation.addByPrefix('idle', 'idleUhOh', 24, false);
	ethan.animation.addByPrefix('idle-2d', 'idle3d', 24, false);
	ethan.animation.addByPrefix('idle-old', 'funny', 24, false);
	ethan.animation.addByPrefix('idle-ew', 'idleEw', 24, false);
	ethan.scrollFactor.set(0.5, 0.5);
	ethan.playAnim('idle');
	ethan.scale.set(0.8, 0.8);
	ethan.zIndex = 2;
	add(ethan);
	
	mare = new Bopper(450, 400, 2).setFrames(Paths.getSparrowAtlas('stages/fellers/r-sheet'));
	mare.animation.addByPrefix('idle', 'what', 24, false);
	mare.animation.addByPrefix('idle-2d', 'idleR2d', 24, false);
	mare.animation.addByPrefix('idle-old', 'funny', 24, false);
	mare.animation.addByPrefix('idle-ew', 'idlePeak', 24, false);
	mare.scrollFactor.set(0.5, 0.5);
	mare.playAnim('idle');
	mare.scale.set(0.8, 0.8);
	mare.zIndex = 2;
	add(mare);
	
	bando = new Bopper(1400, 450, 2).setFrames(Paths.getSparrowAtlas('stages/fellers/bando-sheet'));
	bando.animation.addByPrefix('idle', 'what', 24, false);
	bando.animation.addByPrefix('idle-2d', 'twoDee', 24, false);
	bando.animation.addByPrefix('idle-old', 'funny', 24, false);
	bando.animation.addByPrefix('idle-ew', 'peak', 24, false);
	bando.scrollFactor.set(0.5, 0.5);
	bando.playAnim('idle');
	bando.scale.set(0.8, 0.8);
	bando.zIndex = 2;
	add(bando);
	
	platform = new FlxSprite().loadGraphic(Paths.image(stagePrefix + 'wahoo-world-ground'));
	platform.x = 1300;
	platform.y = 1880;
	platform.setScale(1.2, 1.2);
	platform.zIndex = 3;
	add(platform);
}

function onBeatHit()
{
	dance();
}

var elapsedtime:Float = 0;

function onUpdate(elapsed:Float)
{
	elapsedtime += elapsed;
	shader.setFloat('uTime', elapsedtime);
	
	var angle = 10;
	
	ethan.angle = Math.sin(elapsedtime) * angle;
	ethan.x += Math.cos(elapsedtime) * 0.2;
	ethan.y += Math.sin(elapsedtime) * 1.2;
	
	mare.angle = Math.sin(elapsedtime) * angle;
	mare.x -= Math.cos(elapsedtime) * 0.2;
	mare.y -= Math.sin(elapsedtime) * 1.2;
	
	bando.angle = Math.sin(elapsedtime) * angle;
	bando.x += Math.cos(elapsedtime) * 0.2;
	bando.y += Math.sin(elapsedtime) * 0.9;
}

function onEvent(n:String, v1:String, v2:String)
{
	if (n == 'wahoovoidswitch')
	{
		var bgAssetName = stagePrefix + 'waoo-threedee-stage-' + v1;
		var platformAssetName = stagePrefix + 'wahoo-world-ground-' + v1;
		
		curVariant = '-' + v1;
		
		var bgGraphic = Paths.image(bgAssetName);
		var platformGraphic = Paths.image(platformAssetName);
		
		if (Paths.fileExists('images/' + bgAssetName + '.png')) wavy.loadGraphic(Paths.image(bgAssetName));
		else wavy.loadGraphic(Paths.image(stagePrefix + 'waoo-threedee-stage'));
		
		if (Paths.fileExists('images/' + platformAssetName + '.png')) platform.loadGraphic(Paths.image(platformAssetName));
		else platform.loadGraphic(Paths.image(stagePrefix + 'wahoo-world-ground'));
		
		if (v1 != 'invert' && v1.length > 0)
		{
			ethan.offset.set(ethanOffsets.get(v1)[0], ethanOffsets.get(v1)[1]);
			mare.offset.set(mareOffsets.get(v1)[0], mareOffsets.get(v1)[1]);
			bando.offset.set(bandoOffsets.get(v1)[0], bandoOffsets.get(v1)[1]);
			
			var ethanScale = ethanScales.get(v1);
			var mareScale = mareScales.get(v1);
			var bandoScale = bandoScales.get(v1);
			
			ethan.scale.set(ethanScale, ethanScale);
			mare.scale.set(mareScale, mareScale);
			bando.scale.set(bandoScale, bandoScale);
			
			ethan.idleSuffix = '-' + v1;
			mare.idleSuffix = '-' + v1;
			bando.idleSuffix = '-' + v1;
		}
		else
		{
			ethan.offset.set(0, 0);
			mare.offset.set(0, 0);
			bando.offset.set(0, 0);
			
			ethan.scale.set(0.8, 0.8);
			mare.scale.set(0.8, 0.8);
			bando.scale.set(0.8, 0.8);
			
			ethan.idleSuffix = '';
			mare.idleSuffix = '';
			bando.idleSuffix = '';
		}
		
		dance();
	}
}

function dance()
{
	ethan.dance();
	mare.dance();
	bando.dance();
}
