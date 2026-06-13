import funkin.utils.WindowUtil;

import flixel.addons.display.FlxPieDial;

var timerBG:FlxSprite;
var timer:FlxPieDial;

function onStartCountdown()
{
	WindowUtil.setTitle("Tom's Birthday Bash - Definitive Edition || " + PlayState.SONG.song);
	
	timerBG = new FlxSprite().loadGraphic(Paths.image('UI/placeholder-timer'));
	timerBG.screenCenter(1);
	timerBG.y = FlxG.height - timerBG.height - 30;
	playHUD.add(timerBG);
	
	timer = new FlxPieDial(0, 0, 38, FlxColor.LIME, 150);
	timer.camera = game.camHUD;
	timer.screenCenter(1);
	timer.y = timerBG.y + 26;
	playHUD.add(timer);
}

function onUpdatePost(elapsed:Float)
{
	var curTime:Float = Math.max(0, Conductor.songPosition - ClientPrefs.noteOffset);
	var timerEndOffset:Float = 6000; // i hate flixel
	var timerAmount:Float = FlxMath.remapToRange(FlxMath.bound(curTime, 0, audio.songLength + timerEndOffset), 0, audio.songLength + timerEndOffset, 0, 1);
	if (timerAmount >= 0.96) timerAmount = 1; // i hate flixel 2
	timer.amount = timerAmount;
}

function onDestroy()
{
	WindowUtil.setTitle("Tom's Birthday Bash - Definitive Edition");
}
