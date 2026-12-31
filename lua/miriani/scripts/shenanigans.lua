-- Shenanigan triggers for blade combat, slime machines, and other RP shenanigans
-- Credit: Miriani Soundpack for VIP Mud

ImportXML([=[
<triggers>

  <!-- Blade Combat Sounds -->

  <trigger
   enabled="y"
   group="shenanigans"
   match="^.+ (remove|unsheathe).+(from a .+sheath|with lightning speed)\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/blades/unsheathe")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^You stab at .+'s .+ with .+$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/blades/Stab")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^You swipe at .+'s .+ with .+$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/blades/swipe")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^.+ stabs at your .+ with .+$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/blades/stab")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^.+ swipes at your .+ with .+$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/blades/swipe")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^.+ slashes you.+ with .+$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/blades/swipe")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^You clean the blood off of .+$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/blades/wipe")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^A loud clang fills the air and sparks fly from both weapons as you successfully block .+'s attack with .+$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/blades/block")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^You carefully sheathe .+ in a .+$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/blades/sheathe")</send>
  </trigger>

  <!-- Slime Machine Sounds -->

  <trigger
   enabled="y"
   group="shenanigans"
   match="^A.+ of .+ slams into .+, drenching .+!$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/uncategorized/slimeMachineHit")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^A.+ splats on to .+, leaving .+ with the scent of .+\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/uncategorized/slimeMachineHit")</send>
  </trigger>

  <!-- Scent Sphere Sounds -->

  <trigger
   enabled="y"
   group="shenanigans"
   match="^.+ throws? an? .+ at .+\. An? .+ splats on to .+, leaving .+ with the scent of .+\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>
    local sounds = {"misc/uncategorized/slimeMachineHit", "misc/uncategorized/slimePuddleSplat", "social/neuter/squish"}
    mplay(sounds[math.random(#sounds)])
  </send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^.+ throws? an? .+ at you\. An? .+ falls on .+ with a splat\. You suddenly notice that you smell of .+\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>
    local sounds = {"misc/uncategorized/slimeMachineHit", "misc/uncategorized/slimePuddleSplat", "social/neuter/squish"}
    mplay(sounds[math.random(#sounds)])
  </send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^You smash your foot into a.+ of .+ and it forms a large puddle\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/uncategorized/slimePuddleSplat")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^You smash a.+ of .+ into your face, where it bursts and covers you in .+!$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/uncategorized/slimePuddleSplat")</send>
  </trigger>

  <!-- Paint Canister Explosions -->

  <trigger
   enabled="y"
   group="shenanigans"
   match="^You gleefully puncture a canister of .+ paint, which explodes in your face\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("activity/atmo/gasExplodes")</send>
  </trigger>

  <!-- Toilet Flush Sounds -->

  <trigger
   enabled="y"
   group="shenanigans"
   match="^[A-Za-z]+ press(?:es)? the flushing mechanism on .*\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Bathroom/toiletFlush")</send>
  </trigger>

  <!-- Poo Accident -->

  <trigger
   enabled="y"
   group="shenanigans"
   match="^.+ strains? so hard to .+ that .+$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Bathroom/oops")</send>
  </trigger>

  <!-- Jingle Bells (Holiday) -->

  <trigger
   enabled="y"
   group="shenanigans"
   match="^A loud rendition of Jingle Bells sounds as .+ lights twinkle overhead\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Santa Box Sounds/jingleBell")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^.+ .+ a finger over the touch pad of an impact target array unit and .+ an inert sphere of inoperative bardenium at .+ chosen target\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("ship/combat/cannon")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="An inert sphere of inoperative bardenium misses its target and shatters into sparkling dust that is efficiently suctioned away\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("activity/archaeology/shatter1")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="An inert sphere of inoperative bardenium crashes into .+ and sends it sliding down the pneumatic transport tube\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("activity/archaeology/practice")</send>
  </trigger>


  <!-- Air Freshener Sounds -->

<trigger
   enabled="y"
   group="shenanigans"
   match="^(.+) freshens the room with the scent of (.+)\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("ship/misc/scent")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^You suddenly notice the absence of .+ as the smell of .+ wafts into the room\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("ship/misc/scent")</send>
  </trigger>
  
  <trigger
   enabled="y"
   group="shenanigans"
   match="^You carefully spray a fine mist from .+ at .+\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("ship/misc/scent")</send>
  </trigger>

  <!-- Punching Bag Sounds -->

  <trigger
   enabled="y"
   group="shenanigans"
   match="^.+ slams? .+ into .+ punching bag.+!$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>
    if string.find("%0", "kick") then
      mplay("social/neuter/kick")
    else
      mplay("social/neuter/punch")
    end
  </send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^An? .+ punching bag .*(cries out in pain|shrieks? in agony|emits a long|lets out a blood curdling|lets out a scream|gurgles and moans|scream that cuts off)"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>
    if math.random(2) == 1 then
      local gender = math.random(2) == 1 and "male" or "female"
      mplay("social/" .. gender .. "/shriek")
    else
      mplay("social/neuter/scream")
    end
  </send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^An? .+ punching bag.* swings wildly through the air"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Punching Bags/bagSwings")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^An? .+ punching bag.* is hurled .+ from its position\."
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Punching Bags/bagUnbolt")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^Unable to withstand further punishment, an? .+ punching bag.* splits open"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Punching Bags/bagBreak")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^An? .+ punching bag.* says, &quot;You mad\?&quot;"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Punching Bags/youMad")</send>
  </trigger>

  <!-- Shower Sounds -->

  <trigger
   enabled="y"
   group="shenanigans"
   match="^You slide open the shower door and enter"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Bathroom/showerdoor")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="enters through the sliding glass door\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Bathroom/showerdoor")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="^The .+ water continues to spray down on you"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Bathroom/shower")</send>
  </trigger>

  <trigger
   enabled="y"
   group="shenanigans"
   match="turn.+ the water off"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Bathroom/ShowerEnd")</send>
  </trigger>
    
  <trigger
   enabled="y"
   group="shenanigans"
      match="^(?:You grab|.+? grabs) the handles on an? .+? (?:coffin|casket|sarcophagus)\b.*? and (?:slam|slams) it shut with a resounding bang\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Uncategorized/coffinSlam")</send>
  </trigger>
  
<trigger
   enabled="y"
   group="shenanigans"
   match="^(?:You slowly lower|.+? slowly lowers) the lid on an? .+? (?:coffin|casket|sarcophagus)\b.*?\. It thunks firmly into place, sealing (?:it off|.+? inside)\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Uncategorized/coffinSlam")</send>
  </trigger>
  
  <trigger
   enabled="y"
   group="shenanigans"
   match="^(?:You lift|.+? lifts) the lid on an? .+? (?:coffin|casket|sarcophagus)\b.*?\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Uncategorized/coffinOpen")</send>
  </trigger>
  
  <trigger
   enabled="y"
   group="shenanigans"
   match="^(?:You crash|.+? crashes) an? .+? over (?:your|his|her|their|its) head\.$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Dishes and More/shatter")</send>
  </trigger>
  
  <trigger
   enabled="y"
   group="shenanigans"
   match="^With a deafening bang, an? .+? Christmas cracker explodes in (?:your|.+?'s?) hand\."
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Uncategorized/cracker")</send>
  </trigger>
  
    <trigger
   enabled="y"
   group="shenanigans"
   match="^(?:You solemnly close your eyes, willing patience into your mind and body\.|.+? slams .+? shut\.$)"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Uncategorized/doorslam")</send>
  </trigger>
  
  <trigger
   enabled="y"
   group="shenanigans"
               match="^(?:Sensing adequate kindling, a bright, warm fire erupts inside .+\.|The wood in .+ crackles merrily as the fire continues to burn\.|A few sparks rise from .+ as the fire continues to burn\.|The flames momentarily flare up as they consume .+\.|A wave of heat washes over you as the fire in .+ momentarily intensifies before returning to normal\.)$"
   regexp="y"
   send_to="12"
   sequence="100"
  >
  <send>mplay("misc/Uncategorized/fireplace")</send>
  </trigger>
  
  </triggers>
]=])
