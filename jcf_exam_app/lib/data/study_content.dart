class StudyTopic {
  final String title;
  final String content;
  final List<String> keyPoints;

  const StudyTopic({
    required this.title,
    required this.content,
    required this.keyPoints,
  });
}

class ClusterStudyMaterial {
  final int clusterId;
  final String clusterName;
  final String icon;
  final String overview;
  final List<StudyTopic> topics;

  const ClusterStudyMaterial({
    required this.clusterId,
    required this.clusterName,
    required this.icon,
    required this.overview,
    required this.topics,
  });
}

class StudyContent {
  static List<ClusterStudyMaterial> getAllMaterials() {
    return [
      _cluster1Materials,
      _cluster2Materials,
      _cluster3Materials,
      _cluster4Materials,
      _cluster5Materials,
      _cluster6Materials,
    ];
  }

  static ClusterStudyMaterial getMaterialsByClusterId(int id) {
    return getAllMaterials().firstWhere((m) => m.clusterId == id);
  }

  // CLUSTER 1: Traffic Rules & Road Awareness
  static const _cluster1Materials = ClusterStudyMaterial(
    clusterId: 1,
    clusterName: 'Traffic Rules & Road Awareness',
    icon: '🚦',
    overview: 'This cluster covers the fundamental rules of the road, traffic control systems, road signs, and developing awareness of the driving environment in Jamaica. Understanding these concepts is essential for safe and legal driving.',
    topics: [
      StudyTopic(
        title: 'Traffic Control System Rules',
        content: '''
The traffic control system in Jamaica is governed by the Road Traffic Act and its regulations. All drivers must comply with these rules to ensure road safety for everyone on the road.

TRAFFIC LIGHTS

Traffic signals are the primary means of controlling traffic flow at intersections. Understanding what each light means is critical:

RED LIGHT: You must come to a complete stop behind the stop line or crosswalk. Remain stopped until the light turns green. In Jamaica, turning left on red is NOT permitted unless specifically signed.

AMBER/YELLOW LIGHT: This is a warning that the light is about to change to red. If you can safely stop, you should do so. Do not accelerate to try to beat the light - this is dangerous and illegal.

GREEN LIGHT: You may proceed if the intersection is clear. Always check for pedestrians and other vehicles before entering the intersection, even when you have a green light.

FLASHING RED: Treat this as a stop sign. Come to a complete stop, yield to traffic and pedestrians, then proceed when safe.

FLASHING AMBER: Proceed with caution. Slow down and be prepared to stop if necessary.

GREEN ARROW: You may proceed in the direction of the arrow. Oncoming traffic should be stopped.

RIGHT OF WAY RULES

Understanding right of way prevents accidents and keeps traffic flowing smoothly:

1. Emergency vehicles with activated sirens and flashing lights always have priority. Pull over to the left and stop to let them pass.

2. At unmarked intersections without signs or signals, yield to vehicles approaching from your right.

3. Vehicles already in a roundabout have right of way over vehicles entering.

4. Pedestrians at marked crosswalks always have right of way. Stop and wait for them to completely cross.

5. When entering a main road from a minor road or driveway, yield to all traffic on the main road.

6. At a four-way stop, the first vehicle to arrive has right of way. If two vehicles arrive simultaneously, the vehicle on the right goes first.

SPEED LIMITS IN JAMAICA

Speed limits are set for safety based on road conditions and surrounding areas:

- Built-up/Urban areas: 50 km/h (unless otherwise posted)
- Open/Rural roads: 80 km/h
- Highways: 110 km/h
- School zones: 35 km/h when children are present
- Construction zones: As posted, typically reduced

Remember that these are MAXIMUM limits for ideal conditions. In rain, fog, heavy traffic, or other challenging conditions, you should drive slower than the posted limit.

GENERAL TRAFFIC RULES

- Drive on the LEFT side of the road in Jamaica
- Always carry your driver's license, vehicle registration, and insurance
- Seatbelts are mandatory for all occupants
- Using a mobile phone while driving is illegal unless hands-free
- The legal blood alcohol limit is 35 micrograms per 100ml of breath
- Children under 3 must be in an approved car seat
- Headlights must be used from 6pm to 6am
''',
        keyPoints: [
          'RED means stop completely - no turning on red in Jamaica',
          'AMBER means prepare to stop, not speed up',
          'Emergency vehicles always have priority - pull over and stop',
          'At unmarked intersections, yield to vehicles on your right',
          'Speed limit in towns is 50 km/h, highways 110 km/h',
          'Drive on the LEFT side in Jamaica',
          'Mobile phone use while driving is illegal',
        ],
      ),
      StudyTopic(
        title: 'Road Signs and Markings',
        content: '''
Road signs in Jamaica follow international standards and are designed to communicate important information quickly. Understanding these signs is essential for safe driving.

REGULATORY SIGNS (MUST OBEY)

These signs are typically circular and indicate rules you MUST follow:

Red Circle with White Background: Prohibition signs
- No Entry: Red circle with white horizontal bar
- No Parking: Red circle with blue background and red X
- No Overtaking: Red circle with two cars
- Speed Limit: Red circle with number inside

Blue Circle: Mandatory/Compulsory signs
- Turn Left Only: Blue circle with left arrow
- Turn Right Only: Blue circle with right arrow
- Minimum Speed: Blue circle with number
- Roundabout: Blue circle with arrows in circle

WARNING SIGNS (DANGER AHEAD)

These triangular signs with yellow/amber background alert you to hazards:

- Curve Ahead: Arrow showing direction of curve
- Junction Ahead: Various junction symbols
- Pedestrian Crossing: Figure of person walking
- School Zone: Children symbol
- Slippery Road: Car with wavy lines
- Road Works: Worker with shovel
- Animals Crossing: Animal symbol
- Steep Hill: Car on slope with percentage

INFORMATION SIGNS

Rectangular signs provide helpful information:

Blue Background: General information
- Parking areas
- Hospital direction
- Fuel stations
- Rest areas

Green Background: Direction and distance
- Town names and distances
- Route numbers
- Highway directions

Brown Background: Tourist information
- Historic sites
- Beaches
- Parks and recreation

ROAD MARKINGS

Road markings are painted on the road surface to guide traffic:

WHITE LINES:
- Solid White Line: Do not cross or change lanes
- Broken White Line: May cross when safe to do so
- Double White Lines: Absolutely no crossing

YELLOW LINES:
- Single Yellow Line: No parking during specified hours
- Double Yellow Lines: No stopping or parking at any time
- Yellow Zigzag Lines: No stopping (usually near crossings)

EDGE LINES:
- Mark the boundary between the road and shoulder
- Help guide drivers, especially at night

ARROWS:
- Lane arrows indicate permitted movements
- Follow the arrow for your intended direction
- Get in the correct lane well before the turn

CROSSWALKS:
- Zebra Crossing: Black and white stripes - pedestrians have absolute right of way
- Controlled Crossing: With traffic lights
- School Crossing: Often with special signs and markings

STOP AND GIVE WAY

STOP Sign: Octagonal red sign with white letters
- Come to a COMPLETE stop
- Stop behind the stop line
- Check all directions before proceeding
- Must stop even if no traffic is visible

GIVE WAY/YIELD Sign: Inverted triangle
- Slow down and prepare to stop
- Yield to traffic on the main road
- Proceed only when safe
''',
        keyPoints: [
          'Circular signs are REGULATORY - must obey',
          'Triangular signs are WARNINGS - danger ahead',
          'Rectangular signs are INFORMATIONAL',
          'Solid white line means DO NOT cross',
          'Double yellow lines mean NO stopping ever',
          'STOP sign requires complete stop every time',
          'Zebra crossings give pedestrians absolute right of way',
        ],
      ),
      StudyTopic(
        title: 'Understanding Risk in Driving',
        content: '''
Risk is present every time you drive. The key to safe driving is recognizing, evaluating, and managing risks before they become dangerous situations.

WHAT IS DRIVING RISK?

Risk in driving is the possibility of something harmful happening. Every driving situation contains some level of risk. Good drivers continuously identify hazards and take action to reduce risk.

TYPES OF HAZARDS

Environmental Hazards:
- Weather conditions: Rain makes roads slippery and reduces visibility. Strong winds can push your vehicle. Sun glare can temporarily blind you. Fog severely limits how far you can see.
- Road surface: Potholes can damage your vehicle or cause loss of control. Wet roads reduce tire grip by up to 50%. Gravel or sand can cause skidding. Oil spills are extremely slippery.
- Visibility: Night driving reduces visibility by 90%. Dusk and dawn create challenging lighting. Curves and hills hide what's ahead.

Traffic Hazards:
- Other vehicles: Cars may change lanes without signaling. Vehicles may run red lights. Drivers may be distracted or impaired.
- Vulnerable road users: Pedestrians may step into the road unexpectedly. Cyclists may wobble or swerve. Motorcycles are harder to see.
- Large vehicles: Trucks have large blind spots. Buses stop frequently. They need more room to turn.

Vehicle Hazards:
- Mechanical problems: Brake failure, tire blowout, steering problems
- Poor maintenance: Worn tires, dim lights, worn wipers
- Overloading: Affects handling and braking

Driver Hazards:
- Fatigue: Drowsy driving is as dangerous as drunk driving
- Distraction: Phone use, eating, passengers, daydreaming
- Impairment: Alcohol, drugs, some medications
- Emotions: Anger, stress, rushing

THE RISK MANAGEMENT PROCESS

1. IDENTIFY the hazard - Constantly scan the road for potential dangers

2. EVALUATE the risk - How likely is it? How serious could it be?

3. TAKE ACTION - Reduce speed, increase following distance, change lanes

4. MONITOR - Keep watching to see if the hazard changes

SAFE FOLLOWING DISTANCE

The 3-Second Rule:
Pick a fixed point ahead (sign, tree, etc.). When the vehicle ahead passes it, count "one thousand one, one thousand two, one thousand three." If you reach the point before finishing, you're following too closely.

Increase to 4-6 seconds when:
- Roads are wet or slippery
- Visibility is reduced
- Following motorcycles or large vehicles
- You're tired or stressed
- Driving at night

SCANNING TECHNIQUES

Effective scanning helps you identify hazards early:

- Look 12-15 seconds ahead (about one block in city, quarter mile on highway)
- Check mirrors every 5-8 seconds
- Check blind spots before changing lanes
- Scan intersections left-center-right-left before entering
- Watch for brake lights ahead
- Notice pedestrians and cyclists early

SPACE MANAGEMENT

Create a "safety bubble" around your vehicle:
- Maintain following distance
- Don't drive alongside other vehicles when possible
- Leave escape routes
- Position for maximum visibility
''',
        keyPoints: [
          'Risk is always present - good drivers manage it',
          'Scan 12-15 seconds ahead constantly',
          'Use the 3-second following rule minimum',
          'Increase following distance in bad conditions to 4-6 seconds',
          'Check mirrors every 5-8 seconds',
          'Wet roads reduce grip by 50%',
          'Fatigue is as dangerous as alcohol impairment',
          'Always have an escape route planned',
        ],
      ),
      StudyTopic(
        title: 'Road Features and Traffic Devices',
        content: '''
Understanding road features helps you navigate safely and anticipate changes in driving conditions. Different road types and traffic devices require different approaches.

TYPES OF ROADS

Highways/Motorways:
- Highest speed limits (110 km/h)
- Controlled access - enter/exit at specific points
- Multiple lanes in each direction
- No traffic signals or crossroads
- No pedestrians, cyclists, or slow vehicles allowed
- Minimum speed may apply

Main Roads (A-Roads):
- Connect major towns and cities
- Speed limit typically 80 km/h outside towns
- May have single or multiple lanes
- Traffic signals at major intersections
- Pedestrian crossings present

Secondary Roads (B-Roads):
- Connect smaller communities
- Often narrower than main roads
- May have sharp curves and hills
- Lower traffic volumes
- Watch for farm vehicles and animals

Urban/Town Streets:
- 50 km/h speed limit
- Frequent intersections
- Many pedestrians and cyclists
- Parked vehicles create hazards
- Schools, hospitals, markets nearby

Rural Roads:
- Often narrow and winding
- Limited visibility around corners
- Watch for animals and agricultural equipment
- Road surface may be poor
- Limited street lighting

ROUNDABOUTS

Roundabouts are circular intersections designed to keep traffic flowing:

Approaching a Roundabout:
1. Slow down as you approach
2. Yield to traffic already in the roundabout (from your right)
3. Select the correct lane based on your exit:
   - Left lane: For left turns or going straight
   - Right lane: For right turns
4. Signal left when approaching your exit

In the Roundabout:
- Keep to your lane
- Don't change lanes in the roundabout
- Give way to vehicles on your right
- Watch for vehicles cutting across lanes

Mini-Roundabouts:
- Treat the same as regular roundabouts
- All traffic must go around the center
- Larger vehicles may need to pass over the center

INTERSECTIONS

Types of Intersections:
- Crossroads: Four-way intersection
- T-Junction: Three-way intersection
- Y-Junction: Angled three-way intersection
- Staggered Junction: Offset intersections

Controlled Intersections:
- Have traffic signals, stop signs, or give way signs
- Follow the controls
- Still check before proceeding

Uncontrolled Intersections:
- No signals or signs
- Give way to traffic from the right
- Proceed with extreme caution
- Treat as a yield situation

PEDESTRIAN FACILITIES

Zebra Crossing:
- Black and white stripes
- Pedestrians have absolute priority
- MUST stop if pedestrian is waiting to cross
- Wait until pedestrian has completely crossed

Pelican Crossing:
- Traffic light controlled
- Pedestrians press button to request crossing
- Flashing amber means yield to pedestrians on crossing

Puffin Crossing:
- Similar to pelican but with sensors
- Sensors detect pedestrians and adjust timing
- No flashing amber phase

School Crossings:
- Marked with special signs
- May have crossing guards
- Reduced speed limits when active
- Extra caution required

TRAFFIC CALMING MEASURES

Speed Bumps/Humps:
- Raised sections of road
- Slow down before crossing
- Severe damage possible if crossed at speed

Chicanes:
- Alternating buildouts that force S-pattern driving
- Reduce speed naturally
- May have priority system

Road Narrowing:
- Width restrictions
- May need to yield to oncoming traffic
- Give way signs indicate priority
''',
        keyPoints: [
          'Highway speed limit is 110 km/h with controlled access',
          'Town/urban speed limit is 50 km/h',
          'At roundabouts, yield to traffic from your right',
          'Select lane before entering roundabout based on your exit',
          'Signal left when exiting a roundabout',
          'Zebra crossings give pedestrians ABSOLUTE priority',
          'At uncontrolled intersections, yield to traffic on your right',
          'Always slow down for speed bumps',
        ],
      ),
      StudyTopic(
        title: 'Driving Principles and Best Practices',
        content: '''
Good driving is based on a set of principles that, when applied consistently, make you a safer driver. These principles should become automatic through practice.

THE SYSTEM OF CAR CONTROL

Professional drivers use a systematic approach to every hazard. The system is: Information - Position - Speed - Gear - Acceleration (IPSGA)

INFORMATION (Throughout):
- Take in information by looking, listening, and sensing
- Give information through signals, brake lights, and position
- Assess the situation continuously
- Plan your actions

POSITION:
- Position your vehicle correctly for the situation
- Consider safety, stability, and view
- Position early, well before the hazard
- Leave room for error

SPEED:
- Adjust speed appropriately for conditions
- Use brakes to reduce speed before the hazard
- Be at the right speed BEFORE you need to be

GEAR:
- Select the correct gear for the speed
- Match engine power to requirement
- Enables smooth acceleration when needed
- Don't coast in neutral

ACCELERATION:
- Apply smooth acceleration out of hazard
- Use to stabilize vehicle
- Control rate of acceleration

MIRROR CHECKS

Mirrors should be checked:
- Before signaling
- Before changing speed
- Before changing direction
- Regularly during driving (every 5-8 seconds)
- When approaching hazards

SIGNALING

Signals tell other road users what you intend to do:
- Signal in good time - not too early, not too late
- Signal before you act, not while acting
- Make sure the signal is clear
- Cancel the signal after completing the maneuver
- Use arm signals if lights are not working

POSITIONING YOUR VEHICLE

Normal driving:
- Keep to the left side of your lane
- Maintain a consistent position
- Don't weave or drift

At junctions:
- Left turn: Position to the left
- Right turn: Position to the center of the road
- Allow room for other vehicles to pass

SMOOTH DRIVING

Smooth driving is safe driving:
- Accelerate gradually
- Brake progressively (gentle to firm to gentle)
- Steer smoothly without jerking
- Change gears smoothly

Benefits of smooth driving:
- Better vehicle control
- More comfortable for passengers
- Better fuel economy
- Less wear on the vehicle
- More time to react to hazards

ANTICIPATION

Good drivers anticipate what might happen:
- What could go wrong?
- What might that pedestrian do?
- Will that car pull out?
- Is that child going to run into the road?

Always expect the unexpected and be prepared to react safely.

THE 2-SECOND RULE

Minimum following distance in good conditions:
- Pick a fixed point (sign, pole, tree)
- When the vehicle ahead passes it, count: "One thousand one, one thousand two"
- If you reach the point before finishing, you're too close

CONCENTRATION AND ATTENTION

Stay focused while driving:
- Don't use mobile phones
- Limit conversations with passengers
- Don't eat or drink while driving
- Don't adjust radio/GPS while moving
- Stay alert to road conditions
- Take breaks when tired
''',
        keyPoints: [
          'Use IPSGA: Information-Position-Speed-Gear-Acceleration',
          'Check mirrors before any change in speed or direction',
          'Signal before you act, not during',
          'Smooth driving is safe driving',
          'Use the 2-second rule for following distance',
          'Anticipate what others might do',
          'Stay focused - no phone, minimal distractions',
          'Position your vehicle early for turns',
        ],
      ),
    ],
  );

  // CLUSTER 2: Vehicle Behavior & Road Users
  static const _cluster2Materials = ClusterStudyMaterial(
    clusterId: 2,
    clusterName: 'Vehicle Behavior & Road Users',
    icon: '🚗',
    overview: 'This cluster focuses on understanding how vehicles respond to driver inputs, interacting safely with other road users, managing stress while driving, and minimizing conflict on the road.',
    topics: [
      StudyTopic(
        title: 'Understanding Vehicle Behavior',
        content: '''
Your vehicle responds to your inputs in predictable ways. Understanding these responses helps you maintain control in all situations.

WEIGHT TRANSFER

When you brake, accelerate, or turn, weight shifts within your vehicle:

Braking: Weight transfers FORWARD
- Front tires have more grip
- Rear becomes lighter and may slide
- Brake progressively to manage this

Accelerating: Weight transfers BACKWARD
- Rear tires have more grip
- Front becomes lighter
- In front-wheel-drive cars, may reduce traction

Turning: Weight transfers to OUTSIDE wheels
- Outside tires have more grip
- Inside tires may lose traction
- Sharp turns at high speed can cause rollover

TIRE GRIP

Tires are the only contact between your vehicle and the road. They can only provide a limited amount of grip:

100% of grip can be used for:
- Braking alone
- Accelerating alone
- Turning alone

If you combine actions, you use grip for multiple purposes:
- Braking while turning uses grip for both
- If you exceed available grip, tires will slide
- This is why you should brake BEFORE curves, not during

Factors affecting grip:
- Tire condition and pressure
- Road surface (wet, dry, gravel, ice)
- Speed (higher speed = harder to grip)
- Vehicle weight

UNDERSTEER AND OVERSTEER

Understeer (pushing/plowing):
- Front tires lose grip
- Car continues straight even when steering
- Common in front-wheel-drive cars
- Caused by entering corner too fast
- Response: Reduce speed, ease off accelerator

Oversteer (fishtailing):
- Rear tires lose grip
- Rear of car slides outward
- Common in rear-wheel-drive cars
- Caused by too much acceleration in turn
- Response: Steer into the slide, ease off accelerator

BRAKING SYSTEMS

Standard brakes:
- Pressing pedal creates friction on wheels
- Heat is generated (can cause fade)
- Smooth application is essential

ABS (Anti-lock Braking System):
- Prevents wheels from locking
- Allows steering while braking hard
- Pulsing sensation is normal
- Keep pedal pressed firmly - don't pump

When braking:
- Apply brakes smoothly and progressively
- Increase pressure gradually
- Ease off slightly just before stopping
- Don't brake and steer sharply at the same time

STEERING

Steering wheel techniques:
- Hold at 9 and 3 o'clock (or 10 and 2)
- Use push-pull or hand-over-hand method
- Never cross arms while steering
- Keep hands on wheel at all times

Power steering:
- Makes steering easier
- May feel different at different speeds
- If it fails, steering will be much heavier

VEHICLE DIMENSIONS AND CLEARANCES

Know your vehicle:
- Height (for bridges, car parks, overhangs)
- Width (for narrow roads, parking)
- Length (for parking, turning)
- Ground clearance (for speed bumps, rough roads)
- Turning circle (space needed for U-turns)

OFF-TRACKING

When turning, rear wheels follow a tighter path than front wheels:
- Important when turning near curbs
- Longer vehicles have more off-tracking
- May need to swing wide to clear obstacles
''',
        keyPoints: [
          'Weight transfers forward when braking, backward when accelerating',
          'Tires can only provide 100% grip total - divide between brake/steer/accelerate',
          'Brake BEFORE curves, not during them',
          'ABS prevents wheel lock-up - keep pedal pressed firmly',
          'Understeer = front slides, Oversteer = rear slides',
          'Know your vehicles height, width, and turning circle',
          'Rear wheels follow tighter path than front when turning',
        ],
      ),
      StudyTopic(
        title: 'Sharing the Road with Others',
        content: '''
Roads are shared spaces. Safe driving requires understanding and respecting all road users, especially those more vulnerable than you.

PEDESTRIANS

Pedestrians are the most vulnerable road users:

At Crossings:
- Stop for pedestrians at zebra crossings
- Wait until they have completely crossed
- Don't wave them across - they should decide when safe
- Be patient with slow-moving pedestrians

Special attention for:
- Children: Unpredictable, may run into road
- Elderly: May move slowly, have reduced hearing/vision
- Disabled: May need more time
- Distracted pedestrians: Looking at phones

Near schools, hospitals, markets:
- Expect pedestrians to cross anywhere
- Reduce speed significantly
- Be prepared to stop suddenly

CYCLISTS

Cyclists have the same rights as motor vehicles:

When passing cyclists:
- Give at least 1.5 meters clearance
- Wait if road is too narrow
- Don't squeeze past
- Check for cyclists before turning left

Be aware that cyclists:
- May wobble or swerve to avoid hazards
- Are affected by wind (especially from large vehicles)
- May be hard to see (especially at night)
- Can travel faster than you expect

At junctions:
- Check for cyclists before turning
- They may come up on your left
- Give them time to clear the junction

MOTORCYCLISTS

Motorcycles are harder to see than cars:

Their challenges:
- Smaller profile makes them less visible
- Can be hidden in blind spots
- Affected by wind, road conditions
- May filter through traffic

What you should do:
- Check mirrors and blind spots carefully
- Give them space
- Don't follow too closely
- Be especially careful at junctions
- Look specifically for motorcycles

LARGE VEHICLES (TRUCKS AND BUSES)

Large vehicles have different characteristics:

Blind spots:
- Very large blind spots all around
- If you cant see their mirrors, they cant see you
- Never sit beside a large vehicle at lights

Turning:
- Need more room to turn
- May swing out before turning
- May cross center line on tight corners
- Give them space

Stopping:
- Take much longer to stop
- Leave extra following distance behind them
- Dont cut in front of them

Overtaking:
- Takes longer due to their length
- Wind buffeting when passing
- Ensure plenty of clear road ahead

EMERGENCY VEHICLES

When you see/hear an emergency vehicle:

Immediate actions:
- Check where it's coming from
- Pull over to the LEFT safely
- Stop if necessary
- Wait until it has passed
- Don't panic - move safely

Don't:
- Pull out in front of them
- Follow too closely behind them
- Use their path through traffic
- Block junctions where they might need to turn

OTHER ROAD USERS

Horse riders:
- Pass slowly and wide
- Don't sound horn
- Horses can be spooked easily

Agricultural vehicles:
- May be slow and wide
- Watch for mud on road
- Pass only when safe

Roadwork vehicles:
- Follow their directions
- Prepare to stop
- Don't rush past workers
''',
        keyPoints: [
          'Pedestrians at zebra crossings have absolute right of way',
          'Give cyclists at least 1.5 meters when passing',
          'Motorcycles are hard to see - check twice at junctions',
          'Large vehicles have huge blind spots - stay visible',
          'Pull over to the LEFT for emergency vehicles',
          'Pass horses slowly and quietly - dont use horn',
          'Never cut in front of large vehicles - they cant stop quickly',
        ],
      ),
      StudyTopic(
        title: 'Managing Stress While Driving',
        content: '''
Stress negatively affects your driving ability. Learning to manage stress makes you a safer driver.

HOW STRESS AFFECTS DRIVING

Physical effects:
- Increased heart rate
- Muscle tension (grip steering wheel too tightly)
- Faster breathing
- Sweating
- Reduced peripheral vision ("tunnel vision")

Mental effects:
- Reduced concentration
- Poor decision making
- Increased risk-taking
- Slower reaction times
- Missing important information

Behavioral effects:
- Aggressive driving
- Following too closely
- Speeding
- Impatient actions
- Taking unnecessary risks

COMMON SOURCES OF DRIVING STRESS

External sources:
- Heavy traffic and congestion
- Other drivers' behavior
- Aggressive drivers/road rage
- Weather conditions
- Being lost or unsure of route
- Running late
- Construction and delays

Internal sources:
- Personal problems
- Work stress
- Arguments with passengers
- Fatigue and tiredness
- Hunger or thirst
- Illness
- Pressure to arrive on time

STRESS MANAGEMENT STRATEGIES

Before driving:
- Allow plenty of time for journey
- Plan your route in advance
- Check traffic reports
- Ensure you're well-rested
- Don't drive when very upset or emotional
- Deal with personal issues separately

During driving:
- Practice deep breathing
- Listen to calming music
- Take regular breaks on long journeys
- Accept delays calmly
- Don't take other drivers' behavior personally
- Focus on your own driving, not others

When feeling stressed:
- Recognize the signs early
- Take slow, deep breaths
- Relax your grip on the steering wheel
- Drop your shoulders
- If severely stressed, find a safe place to pull over

DEALING WITH AGGRESSIVE DRIVERS

When confronted by an aggressive driver:
- Don't make eye contact
- Don't respond to gestures or shouting
- Don't engage in competition
- Let them pass
- Stay calm and focused
- Don't take it personally
- Report dangerous behavior if safe to do so

If you feel road rage building:
- Recognize your own anger
- Take deep breaths
- Remember getting angry won't help
- Think about consequences of aggressive action
- Focus on arriving safely, not "winning"

PREVENTING ROAD RAGE

In yourself:
- Don't tailgate
- Use horn sparingly
- Let others merge
- Don't make gestures
- Apologize if you make a mistake
- Give others the benefit of the doubt

Avoiding triggering others:
- Use signals properly
- Don't cut people off
- Don't block overtaking lane
- Don't retaliate to aggression
- Stay predictable in your driving

LONG JOURNEY STRESS MANAGEMENT

Plan properly:
- Know your route
- Check traffic and weather
- Plan rest stops

Take breaks:
- Every 2 hours minimum
- Stop, stretch, walk around
- Have food and drink
- Rest if tired

Keep comfortable:
- Adjust seat properly
- Use air conditioning sensibly
- Stay hydrated
- Have healthy snacks
''',
        keyPoints: [
          'Stress causes tunnel vision and poor decisions',
          'Plan journeys with extra time to reduce stress',
          'Take deep breaths when feeling stressed',
          'Never engage with aggressive drivers',
          'Take breaks every 2 hours on long journeys',
          'If very stressed or upset, pull over safely',
          'Dont take other drivers behavior personally',
          'Use horn sparingly - it can trigger others',
        ],
      ),
      StudyTopic(
        title: 'Defensive Driving Techniques',
        content: '''
Defensive driving means driving to prevent accidents, regardless of what others do. It's about being proactive, not reactive.

THE DEFENSIVE DRIVING MINDSET

Core principles:
- Never assume others will do the right thing
- Assume everyone else might make a mistake
- Always have an escape plan
- Prevention is better than reaction
- Stay calm and focused

VISUAL SCANNING

Looking ahead:
- Scan 12-15 seconds ahead
- In city: About one block
- On highway: About 400 meters
- Look for brake lights, hazards, changes

Checking mirrors:
- Every 5-8 seconds during normal driving
- Before any change in speed or direction
- More frequently in heavy traffic
- Know what's behind and beside you

Blind spots:
- Check before changing lanes
- Turn your head - mirrors don't show everything
- Be especially careful for motorcycles

Intersection scanning:
- Left-Center-Right-Left pattern
- Don't just look - actually see
- Check even when you have right of way
- Watch for late runners

SPACE MANAGEMENT

Space ahead (following distance):
- Minimum 3 seconds in good conditions
- 4-6 seconds in poor conditions
- More for heavy vehicles
- Gives time to react and stop

Space behind:
- If tailgated, increase space ahead
- This compensates for the tailgater
- Consider changing lanes to let them pass

Space to the sides:
- Don't drive alongside others if avoidable
- Leave room to swerve if needed
- Be especially careful near large vehicles

Creating escape routes:
- Always know where you could go
- Keep options open
- Don't box yourself in

THE SIPDE METHOD

Scan: Continuously search for hazards
- Look far ahead
- Check mirrors
- Scan intersections
- Watch sides of road

Identify: Recognize the hazard
- What type of hazard is it?
- Is it moving or stationary?
- Where is it relative to you?

Predict: Anticipate what might happen
- Will it move into your path?
- What might the other driver do?
- What's the worst case scenario?

Decide: Choose your action
- Speed up, slow down, or maintain?
- Change lanes?
- Stop?

Execute: Carry out your decision
- Act smoothly and decisively
- Don't hesitate
- Verify the action worked

SPECIFIC DEFENSIVE TECHNIQUES

At intersections:
- Cover the brake when approaching
- Be ready to stop even on green
- Watch for red-light runners
- Check both directions twice

When being overtaken:
- Maintain steady speed
- Don't speed up
- Move slightly left to give room
- Be predictable

In heavy traffic:
- Maintain safe following distance
- Don't weave between lanes
- Stay alert and patient
- Watch for sudden stops

At night:
- Reduce speed
- Increase following distance
- Don't look directly at oncoming lights
- Be extra cautious at intersections

In bad weather:
- Slow down before conditions require it
- Increase all safety margins
- Use lights appropriately
- Consider stopping if conditions are severe
''',
        keyPoints: [
          'Never assume others will do the right thing',
          'Always have an escape route planned',
          'Scan 12-15 seconds ahead at all times',
          'Check mirrors every 5-8 seconds',
          'Maintain minimum 3 seconds following distance',
          'Use SIPDE: Scan-Identify-Predict-Decide-Execute',
          'Cover the brake at intersections',
          'Increase all safety margins in poor conditions',
        ],
      ),
      StudyTopic(
        title: 'Minimizing Driving Conflicts',
        content: '''
Conflict on the road leads to accidents. By driving courteously and predictably, you can minimize conflicts and keep everyone safer.

CAUSES OF CONFLICT

Driver errors:
- Cutting off other drivers
- Not signaling intentions
- Tailgating
- Blocking overtaking lanes
- Driving too slowly in fast lanes
- Running red lights/stop signs
- Double parking

Aggressive behaviors:
- Road rage incidents
- Competitive driving
- Gestures and shouting
- Deliberate obstruction
- Horn abuse

Poor communication:
- Late or no signals
- Unclear intentions
- Inconsistent speed
- Unpredictable lane changes

PREVENTING CONFLICTS

Be predictable:
- Signal early and clearly
- Maintain consistent speed
- Stay in your lane
- Follow normal traffic patterns

Be courteous:
- Let others merge
- Don't block intersections
- Wave thanks when given way
- Be patient with slower drivers

Communicate clearly:
- Use signals for all maneuvers
- Use headlight flash to alert presence (not to give way)
- Make eye contact when appropriate
- Use hand signals if needed

Avoid triggering actions:
- Don't tailgate
- Don't cut people off
- Don't block the overtaking lane
- Don't drive aggressively

SAFE OVERTAKING

When to overtake:
- When safe and legal
- When you have clear visibility
- When you can complete before hazard
- When it's actually necessary

When NOT to overtake:
- On or near bends
- At or near junctions
- Near pedestrian crossings
- Where prohibited by signs/markings
- In bad weather or poor visibility
- When unsure if safe
- Near bridges or tunnels

Safe overtaking procedure:
1. Check mirrors
2. Signal intention
3. Check blind spot
4. Move out when safe
5. Accelerate past
6. Signal return
7. Check mirror
8. Return to lane with safe gap
9. Cancel signal

LANE DISCIPLINE

Stay left unless:
- Overtaking
- Turning right
- Lanes are marked for different destinations

In multi-lane traffic:
- Choose lane based on destination
- Don't weave between lanes
- Signal before changing lanes
- Check mirrors and blind spots

Don't block:
- Keep left on highways when not overtaking
- Don't sit in blind spots of other vehicles
- Allow faster traffic to pass

JUNCTION CONFLICTS

At give way/yield:
- Be patient
- Don't force your way in
- Wait for a safe gap
- Don't block those behind if clear ahead

When turning right:
- Position correctly in good time
- Wait for a safe gap
- Don't rush across traffic
- Complete turn promptly

At roundabouts:
- Give way to those already in
- Use correct lane
- Signal exits
- Don't cut across lanes

MERGING AND LANE CHANGING

Merging safely:
- Match speed to traffic
- Find a gap
- Signal your intention
- Merge smoothly
- Don't force others to brake

Allowing others to merge:
- Adjust speed to create gaps
- Don't accelerate to close gaps
- Be courteous
- Treat others as you'd want to be treated

DE-ESCALATING CONFLICTS

If conflict starts:
- Don't respond to aggression
- Stay calm
- Don't make eye contact
- Let the other driver go
- Focus on your driving
- Don't try to "win"

If threatened:
- Stay in your vehicle
- Keep doors locked
- Drive to a police station or busy area
- Use phone to call for help if needed
''',
        keyPoints: [
          'Be predictable - signal early and maintain speed',
          'Let others merge - dont close gaps',
          'Never overtake on bends or near junctions',
          'Keep left except when overtaking',
          'Dont respond to aggressive drivers',
          'Make eye contact at junctions to confirm awareness',
          'Wave thanks when given way - promotes courtesy',
          'If threatened, drive to police station or busy area',
        ],
      ),
    ],
  );

  // CLUSTER 3: Safety & Emergency Procedures
  static const _cluster3Materials = ClusterStudyMaterial(
    clusterId: 3,
    clusterName: 'Safety & Emergency Procedures',
    icon: '🚨',
    overview: 'This cluster covers essential safety knowledge including fatigue management, accident procedures, safety standards, and emergency response. This knowledge could save your life or the lives of others.',
    topics: [
      StudyTopic(
        title: 'Fatigue Management',
        content: '''
Driver fatigue is a major cause of serious accidents. Fatigue impairs your driving as much as alcohol, and is estimated to cause 20% of road accidents.

WHY FATIGUE IS DANGEROUS

Effects on driving:
- Slower reaction times
- Poor decision making
- Reduced concentration
- Difficulty staying in lane
- Microsleeps (falling asleep for seconds)
- Eventually, falling asleep at the wheel

Fatigue facts:
- Being awake 17+ hours = 0.05 blood alcohol
- Being awake 24+ hours = 0.10 blood alcohol
- Most fatigue crashes happen between 2-6am and 2-4pm
- Fatigue crashes are often severe (no braking before impact)
- You cant reliably judge how tired you are

WARNING SIGNS OF FATIGUE

Early signs:
- Frequent yawning
- Heavy or drooping eyelids
- Difficulty focusing
- Restlessness
- Irritability

Danger signs:
- Drifting in lane or onto rumble strips
- Missing signs, exits, or turns
- Difficulty maintaining speed
- Head nodding
- Cant remember last few kilometers
- Braking late for hazards

CAUSES OF FATIGUE

Sleep debt:
- Less than 7-8 hours sleep
- Poor quality sleep
- Irregular sleep schedule
- Accumulated lack of sleep

Circadian rhythm:
- Natural drowsiness at night (2-6am)
- Afternoon dip (2-4pm)
- Worse if sleep deprived

Other factors:
- Long driving periods without breaks
- Monotonous roads (straight, empty)
- Warm vehicle interior
- Heavy meals
- Some medications
- Underlying sleep disorders

PREVENTING FATIGUE

Before driving:
- Get 7-8 hours quality sleep
- Dont start a long trip if already tired
- Avoid alcohol the night before
- Plan rest stops in advance
- Consider time of day

Planning long trips:
- Maximum 8-10 hours driving per day
- Break every 2 hours minimum
- Share driving if possible
- Plan overnight stops for very long trips
- Avoid driving during body clock low points

During driving:
- Keep the vehicle cool (not warm)
- Take regular breaks - stop, walk around, get fresh air
- Stay hydrated
- Avoid heavy meals
- Have light, healthy snacks
- Dont rely on caffeine alone

IF YOU FEEL DROWSY

Immediate actions:
- Recognize the warning signs
- STOP as soon as safely possible
- Do NOT try to push through
- Find a safe place to rest

Short-term fixes:
- Take a 15-20 minute nap (set an alarm)
- Have a caffeinated drink (takes 20 mins to work)
- Combine: caffeine then nap while it kicks in
- Walk around, stretch, get fresh air

Things that DON'T work:
- Opening windows
- Turning up the radio
- Talking to passengers
- Face slapping
- Short stops without sleep

Long-term solution:
- Get proper rest before continuing
- If very tired, sleep for the night
- Consider alternative transport
- Never risk lives by driving exhausted

LEGAL REQUIREMENTS

Driver duty:
- Fit to drive at all times
- Not impaired by fatigue
- Professional drivers have regulated hours

Consequences:
- Penalties for driving while fatigued
- Severe penalties if you cause an accident
- Insurance may not cover fatigue-related crashes
''',
        keyPoints: [
          '17 hours awake equals 0.05 blood alcohol impairment',
          'Most fatigue crashes occur 2-6am and 2-4pm',
          'Stop driving if you notice warning signs of fatigue',
          'Take breaks every 2 hours minimum on long trips',
          'A 15-20 minute nap is effective - opening windows is NOT',
          'Get 7-8 hours sleep before long journeys',
          'Maximum 8-10 hours driving per day',
          'Never try to push through fatigue - its deadly',
        ],
      ),
      StudyTopic(
        title: 'Accident and Emergency Procedures',
        content: '''
Knowing what to do in an accident can save lives and protect your legal interests. Stay calm and follow these procedures.

IF YOU ARE INVOLVED IN AN ACCIDENT

Immediate actions:
1. STOP - Leaving the scene is illegal
2. Turn off the ignition
3. Turn on hazard lights
4. Check yourself for injuries
5. Check passengers
6. If possible, set up warning triangles

Securing the scene:
- Move vehicles if safe and blocking traffic
- If cant move, leave in place
- Put on high-visibility vest if you have one
- Keep people away from traffic
- Watch for fuel leaks
- Dont smoke near the scene

CALLING EMERGENCY SERVICES

Jamaica emergency numbers:
- Police: 119
- Ambulance: 110
- Fire: 110

Information to provide:
- Exact location (road name, landmarks)
- Number of vehicles involved
- Number of people injured
- Type of injuries if visible
- Any hazards (fire, fuel leak, blocked road)
- Your name and phone number

Stay on the line:
- Follow dispatcher instructions
- Provide updates if situation changes
- Don't hang up until told

HELPING THE INJURED

Only help if you can do so safely:
- Don't put yourself at risk
- Don't move injured people unless in immediate danger (fire, explosion)
- Moving someone with spinal injury can cause paralysis

First aid priorities:
1. Check for danger
2. Check responsiveness (are they conscious?)
3. Open airway (tilt head, lift chin)
4. Check breathing
5. Control severe bleeding (apply pressure)
6. Treat for shock (keep warm, elevate legs)
7. Reassure and comfort

If someone is not breathing:
- Call for help immediately
- Begin CPR if trained
- Continue until help arrives

EXCHANGING INFORMATION

You must exchange with other parties:
- Full name
- Address
- Phone number
- Drivers license number
- Vehicle registration number
- Insurance company and policy number

Also note:
- Make and model of vehicles
- Color of vehicles
- Description of damage
- Time and location
- Weather and road conditions
- Names of any witnesses

DOCUMENTING THE ACCIDENT

Take photos of:
- Overall scene from multiple angles
- Damage to all vehicles
- Road conditions
- Skid marks
- Traffic signs/signals
- Any injuries

Make notes on:
- What happened
- Direction each vehicle was traveling
- Speed (estimated)
- What was said
- Weather conditions
- Visibility

Do NOT:
- Admit fault or apologize
- Sign anything except police forms
- Accept responsibility

REPORTING REQUIREMENTS

You must report to police if:
- Anyone is injured
- Other party didn't stop
- You cant exchange information
- Theres significant property damage

Report within 24 hours to police and your insurance company.

When police arrive:
- Cooperate fully
- Provide information truthfully
- Get a case number
- Get officers details

AFTER THE ACCIDENT

Insurance claims:
- Report to insurance promptly
- Provide all documentation
- Get repair estimates
- Keep receipts for all expenses

Medical attention:
- Get checked even if you feel fine
- Some injuries appear later
- Document all injuries
- Keep medical records

Legal considerations:
- Don't discuss fault with anyone except police/lawyer
- Don't sign documents you don't understand
- Consider legal advice for serious accidents
- Keep all documentation
''',
        keyPoints: [
          'STOP at the scene - leaving is illegal',
          'Call 119 for Police, 110 for Ambulance/Fire',
          'Dont move injured people unless immediate danger',
          'Exchange name, address, license, registration, insurance',
          'Take photos of everything at the scene',
          'Never admit fault or apologize at the scene',
          'Report to police within 24 hours',
          'Get medical check even if you feel fine',
        ],
      ),
      StudyTopic(
        title: 'Vehicle Safety Standards',
        content: '''
Safety equipment and standards save lives. Understanding and using them correctly is essential.

SEATBELTS

Why seatbelts matter:
- Reduce risk of death by 45%
- Reduce serious injury risk by 50%
- Keep you in control position
- Prevent ejection from vehicle
- Allow airbags to work properly

Legal requirements:
- Driver and all passengers must wear seatbelts
- Driver is responsible for ensuring children wear them
- Failure to wear seatbelt is an offense

Correct wearing:
- Lap belt across hips, not stomach
- Shoulder belt across chest, not neck
- Belt should be snug, not loose
- No twisted straps

Seatbelt limitations:
- Replace after any accident
- Check regularly for damage
- Don't use damaged belts
- Proper adjustment is essential

CHILD RESTRAINTS

Legal requirements:
- Children under 3 must be in approved car seat
- Children 3-11 should use appropriate restraint
- Rear seats are safest for children

Types of child seats:
- Rear-facing baby seats (birth-12 months)
- Forward-facing child seats (9 months-4 years)
- Booster seats (4-11 years)
- Adult belt only when seat belt fits properly

Installation:
- Follow manufacturer instructions
- Check seat is secure (shouldn't move more than 2cm)
- Never place rear-facing seat in front with active airbag

AIRBAGS

How they work:
- Deploy in fraction of a second in crash
- Work WITH seatbelts, not instead of
- Reduce head injury risk significantly
- Deflate immediately after inflation

Safety points:
- Always wear seatbelt with airbag
- Sit at least 25cm from steering wheel
- Children under 12 should be in rear
- Never put rear-facing child seat in front
- Don't place objects on dashboard
- Report airbag warning light immediately

Types:
- Front airbags (driver and passenger)
- Side airbags (door or seat mounted)
- Curtain airbags (protect head in side impact)
- Knee airbags

HEAD RESTRAINTS

Purpose:
- Prevent whiplash in rear-end collisions
- Reduce neck injuries by 40%

Correct adjustment:
- Top level with top of head or ears
- As close to head as comfortable
- Locked in position

Don't:
- Remove or lower head restraints
- Tilt seat back too far

LIGHTS AND SIGNALS

Requirements:
- All lights must be working
- Check regularly
- Replace blown bulbs immediately

Types:
- Headlights: Low beam and high beam
- Tail lights: Red at rear
- Brake lights: Brighter red when braking
- Turn signals: Amber flashing
- Hazard lights: All turn signals flashing
- Reverse lights: White

Using lights:
- Headlights from sunset to sunrise
- Use in reduced visibility
- Dip for oncoming traffic
- Dip when following other vehicles

VEHICLE SAFETY CHECKS

Daily checks:
- Lights working
- Tires condition and pressure
- Fluid levels
- Windscreen clean
- Mirrors adjusted
- Brakes working

Regular maintenance:
- Service as per manufacturer schedule
- Address warning lights immediately
- Keep vehicle roadworthy
- Annual fitness inspection

EMERGENCY EQUIPMENT

Required/recommended:
- Warning triangle
- First aid kit
- Fire extinguisher
- High-visibility vest
- Torch/flashlight
- Basic tools

Knowing locations:
- Know where all equipment is stored
- Check regularly that it's there
- Know how to use each item
''',
        keyPoints: [
          'Seatbelts reduce death risk by 45%',
          'Children under 3 must be in approved car seat',
          'Never put rear-facing child seat with active airbag',
          'Sit at least 25cm from steering wheel',
          'Head restraints should be level with top of head',
          'All lights must work - check daily',
          'Use headlights from sunset to sunrise',
          'Keep emergency equipment in vehicle and know how to use it',
        ],
      ),
      StudyTopic(
        title: 'Recognizing and Responding to Emergencies',
        content: '''
Being prepared to respond to emergencies on the road can help save lives - yours and others.

RECOGNIZING EMERGENCY SITUATIONS

Signs of a crash ahead:
- Sudden brake lights
- Vehicles stopped or slowing suddenly
- Debris on road
- Emergency vehicles approaching
- Smoke or fire visible
- People standing on roadside

Signs of driver emergency in front:
- Erratic driving
- Swerving between lanes
- Sudden unexplained stopping
- Vehicle hitting barriers or curbs

Vehicle emergencies:
- Warning lights on dashboard
- Strange sounds or smells
- Loss of power or steering
- Smoke from engine or tires
- Flat tire or blowout

BRAKE FAILURE

If brakes fail:
1. Pump brake pedal rapidly (may restore pressure)
2. Apply parking/emergency brake gradually
3. Downshift to lower gears
4. Use engine braking
5. Look for escape route (soft shoulder, uphill)
6. Sound horn and flash lights to warn others
7. If must hit something, choose glancing blow over head-on
8. Turn off ignition when safe

Prevention:
- Regular brake maintenance
- Respond to warning signs early
- Check brake fluid regularly

TIRE BLOWOUT

Front tire blowout:
- Vehicle pulls to side of blowout
- Grip steering firmly
- Do NOT brake hard
- Ease off accelerator gradually
- Steer straight
- Let vehicle slow naturally
- Pull off road when safe

Rear tire blowout:
- Vehicle may fishtail
- Grip steering firmly
- Accelerate slightly to stabilize
- Steer gently straight
- Gradually slow down
- Pull off road safely

STEERING FAILURE

If power steering fails:
- Steering will become very heavy
- You CAN still steer, just harder
- Use both hands with firm grip
- Slow down gradually
- Pull over as soon as safe
- Do not drive further

If steering locks:
- This should never happen with engine running
- If it does, engine may have stalled
- Restart engine if possible
- Pull over immediately

ACCELERATOR STUCK

If accelerator sticks:
1. Shift to neutral (N)
2. Apply brakes firmly
3. Focus on steering to safety
4. Turn off ignition only when safe/stopped
5. Pull over

Don't:
- Reach down to fix while moving
- Panic
- Turn off ignition while moving fast (loses power steering)

ENGINE FIRE

If you see/smell smoke:
1. Signal and pull over immediately
2. Turn off ignition
3. Get everyone out and away (30+ meters)
4. Do NOT open hood (oxygen feeds fire)
5. Call emergency services
6. Use fire extinguisher ONLY if safe and fire is small

VEHICLE IN WATER

If vehicle goes into water:
1. Release seatbelt immediately
2. Don't try to open door (water pressure)
3. Open window before electronics fail
4. If window won't open, wait for water to fill (equalizes pressure)
5. Push door open when car filled
6. Swim to surface

WITNESSING AN ACCIDENT

Approaching the scene:
1. Slow down, put on hazards
2. Park safely away from scene
3. Turn off your engine
4. Check for danger before approaching
5. Call emergency services

Assisting at scene:
- Keep yourself safe
- Direct traffic if safe to do so
- Don't move injured unless immediate danger
- Provide first aid within your capability
- Comfort and reassure victims
- Give details to emergency services

EMERGENCY VEHICLE APPROACHING

When you see/hear emergency vehicle:
1. Stay calm
2. Check mirrors
3. Pull to LEFT if safe
4. Stop if necessary
5. Don't stop on crossings or junctions
6. Wait until it passes
7. Check before moving off

Don't:
- Panic and brake suddenly
- Pull out in front of them
- Follow them through traffic
- Block their path
''',
        keyPoints: [
          'Brake failure: pump brakes, use parking brake, downshift',
          'Tire blowout: grip wheel, dont brake hard, slow gradually',
          'Power steering failure: you CAN still steer, just harder',
          'Stuck accelerator: shift to neutral, brake, steer to safety',
          'Engine fire: stop, turn off, get everyone out, call emergency',
          'Vehicle in water: release belt, open window, swim out',
          'Pull to LEFT for emergency vehicles',
          'Never move injured people unless immediate danger',
        ],
      ),
    ],
  );

  // Continuing with clusters 4, 5, 6...
  static const _cluster4Materials = ClusterStudyMaterial(
    clusterId: 4,
    clusterName: 'Vehicle Inspection & Preparation',
    icon: '🔧',
    overview: 'This cluster covers the essential checks and preparations every driver should make before driving, including vehicle inspection, proper setup, and environmentally responsible driving.',
    topics: [
      StudyTopic(
        title: 'Daily Vehicle Inspection',
        content: '''
A daily vehicle inspection helps identify problems before they become dangerous. Make this part of your routine.

THE WALK-AROUND CHECK

Before entering your vehicle, walk around it checking:

Tires:
- Adequate tread depth (minimum 1.6mm, 3mm recommended)
- Proper inflation (check when cold)
- No bulges, cuts, or damage
- Check spare tire too

Lights:
- Headlights (low and high beam)
- Tail lights
- Brake lights
- Turn signals
- Reverse lights
- Hazard lights

Body:
- Any new damage
- Mirrors intact
- Windows not cracked
- Nothing blocking lights

Under the vehicle:
- Look for fluid leaks
- Nothing hanging down
- No debris caught underneath

UNDER THE HOOD CHECKS

Engine oil:
- Check with engine cold
- Remove dipstick, wipe, insert, remove, read
- Should be between min and max marks
- Check color (black = needs changing)

Coolant:
- Check expansion tank level
- Should be between min and max when cold
- Never open radiator cap when hot
- Check for leaks

Brake fluid:
- Check reservoir level
- If low, may indicate brake wear or leak
- Use correct fluid type only

Power steering fluid:
- Check reservoir
- Top up if low

Windscreen washer fluid:
- Fill regularly
- Use proper washer fluid, not just water

Battery:
- Terminals clean and tight
- No corrosion buildup
- Secure in place

THE POWERDIVE CHECK

Use this memory aid for daily checks:

P - Petrol (fuel level adequate?)
O - Oil (engine oil level correct?)
W - Water (coolant and washer fluid OK?)
E - Electrics (lights, indicators working?)
R - Rubber (tires condition and pressure?)

D - Damage (any new dents, cracks?)
I - Interior (mirrors, seatbelts OK?)
V - View (windows and mirrors clean?)
E - Emergency equipment (warning triangle, first aid kit?)

INTERIOR CHECKS

Seatbelts:
- Pull to check latching
- Check for damage or fraying
- Ensure they retract properly

Mirrors:
- Clean and clear
- Properly adjusted
- Secure, not loose

Controls:
- Pedals free of obstructions
- All switches working
- Warning lights functioning

Visibility:
- Windows clean inside and out
- No obstructions on dashboard
- Air vents clear

WEEKLY CHECKS

Tire pressure:
- Check when tires are cold
- Use proper gauge
- Include spare tire
- Adjust for load if necessary

Tire tread:
- Check depth at multiple points
- Look for uneven wear
- Check for objects in tread

All fluid levels:
- Engine oil
- Coolant
- Brake fluid
- Power steering fluid
- Washer fluid
- Transmission fluid

MONTHLY CHECKS

Battery:
- Check for corrosion
- Ensure connections tight
- Test if older than 3 years

Wiper blades:
- Check for wear
- Test operation
- Replace if streaking

Lights alignment:
- Headlights pointing correctly
- Not blinding other drivers

DOCUMENTATION

Keep in vehicle:
- Driver's license
- Vehicle registration
- Insurance certificate
- Fitness certificate
- Any required permits

Check validity:
- Before expiry dates
- Renew in time
''',
        keyPoints: [
          'Use POWERDIVE: Petrol, Oil, Water, Electrics, Rubber, Damage, Interior, View, Emergency',
          'Check engine oil and coolant when engine is COLD',
          'Minimum tire tread depth is 1.6mm (3mm recommended)',
          'Check tire pressure weekly when tires are cold',
          'All lights must work - check daily',
          'Keep all documents valid and in the vehicle',
          'Look for fluid leaks under the vehicle',
          'Walk around vehicle before entering each day',
        ],
      ),
      StudyTopic(
        title: 'Pre-Driving Preparation',
        content: '''
Proper preparation before driving ensures comfort and safety throughout your journey.

APPROACHING YOUR VEHICLE

Before getting in:
- Walk around and inspect (daily check)
- Check for obstacles around vehicle
- Look underneath for animals/children
- Check path for reversing is clear
- Have keys ready

Security awareness:
- Be aware of surroundings
- Check back seat before entering
- Lock doors once inside

ADJUSTING THE SEAT

Correct position:
- Sit well back in seat
- Legs reach pedals with slight knee bend
- Knees should not hit dashboard or wheel
- Thighs supported by seat
- Back firmly against backrest

Distance from wheel:
- Arms slightly bent when holding wheel
- Can grip top of wheel comfortably
- No stretching to reach controls
- Good view over dashboard

Height adjustment (if available):
- Clear view of road and mirrors
- See all instruments clearly
- Adequate headroom
- Clear view of the road ahead

HEAD RESTRAINT ADJUSTMENT

Correct position:
- Top level with top of head (or ears minimum)
- As close to head as comfortable
- Locked in position
- This prevents whiplash in rear collision

MIRROR ADJUSTMENT

Interior mirror:
- Full view of rear window
- Shows maximum road behind
- No blind spots from pillars
- Minimal glare position at night

Left side mirror:
- Small view of vehicle side
- Maximum view of road behind/beside
- Horizon in center of mirror

Right side mirror:
- Small view of vehicle side
- Maximum view of road behind/beside
- Horizon in center of mirror

Remember: Mirrors have blind spots - always turn head to check

STEERING WHEEL ADJUSTMENT

Position:
- Allows comfortable grip at 9 and 3 (or 10 and 2)
- Arms slightly bent
- Can see instruments clearly
- Airbag pointing at chest, not face

Height and reach (if adjustable):
- Thighs not touching wheel when operating pedals
- Comfortable reach to controls

SEATBELT

Before starting:
- Fasten seatbelt immediately after sitting
- Ensure all passengers are belted
- Check children are properly secured

Correct fit:
- Lap belt across hips, not stomach
- Shoulder belt across chest, not neck
- No twists in belt
- Belt should be snug

STARTING THE ENGINE

Check before starting:
- Parking brake applied
- Gear in neutral (manual) or Park (automatic)
- All passengers belted
- Mirrors adjusted

Starting procedure:
1. Insert key or press start button
2. Dont press accelerator (fuel injection)
3. Wait for engine to settle
4. Check warning lights go out
5. Allow brief warm-up if cold

Dashboard check:
- No warning lights remaining
- Fuel level adequate
- Temperature gauge normal

BEFORE MOVING OFF

Safety checks:
- Mirrors (all three)
- Blind spots (over both shoulders)
- Foot on brake
- Appropriate gear selected

Observation routine (MSM):
- Mirrors
- Signal (if necessary)
- Maneuver

Moving off:
- Release parking brake
- Light accelerator
- Smooth clutch release (manual)
- Check mirror again
- Accelerate gently
''',
        keyPoints: [
          'Walk around vehicle and check before entering',
          'Adjust seat so legs have slight bend at knee',
          'Head restraint top level with top of head',
          'Interior mirror shows full rear window',
          'Side mirrors show small part of vehicle plus road behind',
          'Fasten seatbelt before starting engine',
          'Check all warning lights before moving',
          'MSM routine: Mirrors, Signal, Maneuver',
        ],
      ),
      StudyTopic(
        title: 'Eco-Friendly Driving',
        content: '''
Environmentally sustainable driving reduces fuel consumption, emissions, and costs while extending vehicle life.

WHY ECO-DRIVING MATTERS

Environmental benefits:
- Reduces CO2 and other emissions
- Decreases air pollution
- Conserves fuel resources
- Reduces climate change impact

Personal benefits:
- Saves money on fuel (10-25% reduction)
- Less wear on vehicle
- Lower maintenance costs
- Smoother, more comfortable driving
- Often safer driving too

ECO-DRIVING TECHNIQUES

Smooth acceleration:
- Accelerate gently and progressively
- Avoid rapid acceleration from stops
- Aim for smooth speed build-up
- Harsh acceleration uses 20% more fuel

Maintaining steady speed:
- Avoid unnecessary speed changes
- Use cruise control on highways
- Anticipate traffic flow
- Steady speeds use less fuel

Early gear changes (manual):
- Change up early (2000-2500 RPM)
- Dont over-rev the engine
- Higher gears are more efficient
- Skip gears when appropriate (3rd to 5th)

Engine braking:
- Ease off accelerator early when slowing
- Use engine braking instead of heavy braking
- Coast in gear (not neutral) to decelerate
- Modern cars use no fuel when decelerating in gear

Avoiding idling:
- Turn off engine if stopped more than 1 minute
- Dont warm up excessively - modern cars dont need it
- Idling wastes fuel and creates pollution

SPEED AND FUEL CONSUMPTION

Speed effects:
- Optimum fuel efficiency is usually 55-70 km/h
- Fuel use increases significantly above 80 km/h
- At 110 km/h, uses 25% more fuel than at 80 km/h
- Every 10 km/h over 80 adds significantly to consumption

Drive at appropriate speeds:
- Follow speed limits
- Dont rush - time saved is minimal
- Smoother driving at moderate speeds saves fuel

VEHICLE MAINTENANCE FOR EFFICIENCY

Tire pressure:
- Under-inflated tires increase fuel consumption
- Check weekly when cold
- Correct pressure for your load
- Under-inflation by 10% increases fuel use by 2%

Regular servicing:
- Keeps engine efficient
- Clean air filter improves efficiency
- Proper oil reduces friction
- Tune-ups maintain performance

REDUCING LOAD AND DRAG

Remove unnecessary weight:
- Every 50kg extra uses 2% more fuel
- Empty boot/trunk of unnecessary items
- Dont carry unneeded equipment

Reduce air resistance:
- Remove roof rack when not in use
- Close windows at high speed
- Remove roof box when empty

Air conditioning:
- Uses 5-10% more fuel
- Use sparingly
- Consider opening windows at low speeds
- Close windows and use AC at higher speeds

PLANNING JOURNEYS

Trip planning:
- Combine short trips
- Avoid peak traffic times
- Use most efficient route
- Consider alternatives (public transport, car share)

Cold starts:
- A cold engine uses more fuel
- Combine trips to keep engine warm
- Dont idle to warm up - drive gently instead

MONITORING YOUR DRIVING

Use trip computer:
- Monitor fuel consumption
- Try to improve your figures
- Learn what affects efficiency

Eco-driving feedback:
- Many vehicles have eco indicators
- Use them to guide your driving
- Aim for green/positive feedback
''',
        keyPoints: [
          'Smooth acceleration saves 10-25% fuel',
          'Change gears early (2000-2500 RPM)',
          'Optimum efficiency is 55-70 km/h',
          'Every 10 km/h over 80 significantly increases fuel use',
          'Under-inflated tires increase fuel consumption',
          'Remove roof rack when not using - reduces drag',
          'Turn off engine if stopped more than 1 minute',
          'AC uses 5-10% more fuel - use sparingly',
        ],
      ),
    ],
  );

  static const _cluster5Materials = ClusterStudyMaterial(
    clusterId: 5,
    clusterName: 'Driving Skills & Maneuvers',
    icon: '🎯',
    overview: 'This cluster covers practical driving skills including night driving, overtaking, defensive driving, reversing, parking, and navigating intersections safely.',
    topics: [
      StudyTopic(
        title: 'Night Driving',
        content: '''
Night driving presents unique challenges due to reduced visibility. Understanding these challenges and adapting your driving is essential.

CHALLENGES OF NIGHT DRIVING

Reduced visibility:
- Headlights illuminate limited distance (30-100m)
- Peripheral vision severely reduced
- Colors harder to distinguish
- Depth perception affected
- Details visible only in lit areas

Other challenges:
- Glare from oncoming headlights
- Tiredness more likely (circadian rhythm)
- More impaired drivers on roads
- Pedestrians harder to see
- Animals more active

Statistics:
- Night accidents are more severe
- Fatal accidents higher at night
- Pedestrian deaths peak at night
- Fatigue-related crashes common

HEADLIGHT USAGE

Low beam (dipped):
- Use in built-up areas
- When following other vehicles
- When meeting oncoming traffic
- In fog, rain, or mist
- Illuminates 30-40 meters

High beam (main beam):
- Use on unlit roads when alone
- Illuminates 100+ meters
- MUST dip for oncoming vehicles (200m away)
- MUST dip when following others (150m behind)
- Failure to dip is dangerous and illegal

When to use headlights:
- Required from sunset to sunrise
- During reduced visibility (rain, fog)
- When cant see clearly 100m ahead
- Whenever wipers are needed

TECHNIQUES FOR NIGHT DRIVING

Speed adjustment:
- Drive so you can stop within visible distance
- If headlights show 40m, ensure you can stop in 40m
- Reduce speed significantly
- Much slower than daytime on same road

Following distance:
- Increase to 4+ seconds
- Harder to judge distance at night
- More time needed to react

Dealing with glare:
- Dont look directly at oncoming lights
- Look at left edge of road
- Use road markings as guide
- Briefly close one eye if severely dazzled
- Slow down if blinded
- Flash lights if oncoming driver has high beam

Fatigue management:
- More likely at night
- Take more frequent breaks
- Ensure well-rested before driving
- Stop if drowsy
- Watch for microsleeps

VISIBILITY AND BEING SEEN

Making yourself visible:
- Ensure all lights working
- Keep headlights properly aimed
- Use fog lights only in fog
- Keep windscreen clean (inside and out)

Seeing hazards:
- Watch for pedestrians in dark clothing
- Look for reflections (eyes of animals)
- Scan areas beyond headlight beam
- Be aware of unlit vehicles
- Watch for cyclists

Windscreen care:
- Clean inside and out
- Replace worn wipers
- Dont smoke in vehicle (film on glass)
- Use demister if needed

SPECIAL SITUATIONS

Unlit roads:
- High beam when alone
- Watch for sudden bends
- Be prepared for animals
- Reduce speed significantly

Lit urban areas:
- Low beam always
- Watch for pedestrians
- Many distractions
- Frequent intersections

Motorways:
- Less challenging (good lighting)
- Still need extra care
- Fatigue risk higher
- Watch for stopped vehicles

Rain at night:
- Double difficulty
- Reduce speed more
- Reflections can be confusing
- Keep extra distance
''',
        keyPoints: [
          'Headlights illuminate only 30-100m - adjust speed accordingly',
          'Dip headlights for oncoming traffic (within 200m)',
          'Dip when following others (within 150m)',
          'Increase following distance to 4+ seconds at night',
          'Dont look directly at oncoming headlights',
          'Watch for pedestrians and cyclists in dark clothing',
          'Keep windscreen clean inside and out',
          'Fatigue is more likely at night - take more breaks',
        ],
      ),
      StudyTopic(
        title: 'Safe Overtaking',
        content: '''
Overtaking is one of the most dangerous maneuvers. It must only be done when safe and necessary.

WHEN TO OVERTAKE

Good reasons:
- Vehicle ahead is significantly slower
- Road conditions allow safe overtaking
- Clear visibility of road ahead
- Legal to overtake
- You can complete within speed limit

When NOT to overtake:
- On or near bends
- Near junctions
- Near pedestrian crossings
- On hills without clear view
- In poor visibility
- Where signs prohibit overtaking
- Near bridges, tunnels, or narrow sections
- When unsure if safe
- Not really necessary

ASSESSING IF SAFE

Check:
- Road markings (solid lines prohibit)
- Signs (no overtaking signs)
- Road ahead (clear for sufficient distance)
- Oncoming traffic
- Vehicles behind (may also be overtaking)
- Speed of vehicle ahead

Distance needed:
At 80 km/h overtaking vehicle at 60 km/h:
- Need about 300 meters clear road
- Takes about 10 seconds
- Much more at higher speeds
If in doubt, don't overtake

THE OVERTAKING PROCEDURE

1. Position and observe:
   - Get good view ahead
   - Check mirrors
   - Assess if safe

2. Mirrors:
   - Interior mirror
   - Right mirror
   - Check no one overtaking you

3. Signal:
   - Signal right in good time
   - Check mirrors again

4. Check blind spot:
   - Quick glance over right shoulder
   - Ensure nothing there

5. Move out:
   - When clear, move out decisively
   - Accelerate to pass

6. Pass:
   - Pass with good margin
   - Don't cut in too soon

7. Return:
   - Signal left when safe
   - Check left mirror
   - Return to left lane
   - Leave good gap before pulling in
   - Cancel signal

SPECIAL OVERTAKING SITUATIONS

Overtaking cyclists:
- Give at least 1.5 meters space
- Pass only when safe
- Don't squeeze past
- Be aware of wind effect

Overtaking large vehicles:
- Takes longer due to length
- Need more clear road
- Wind buffeting when passing
- They may not see you

Being overtaken:
- Maintain steady speed
- Don't speed up
- Move left to give room
- Let them pass safely

Multiple vehicles:
- Don't pass multiple vehicles in one go
- Pull back in between if needed
- Reassess after each vehicle

DANGEROUS OVERTAKING

Never overtake:
- On blind corners
- On blind hills
- Near junctions
- When road narrows
- Near road works
- When view is blocked
- When you have to exceed speed limit

Abort if unsafe:
- If situation changes, drop back
- Don't commit if uncertain
- Better to wait than crash
''',
        keyPoints: [
          'Need about 300m clear road to overtake at 80 km/h',
          'Never overtake on bends, hills, or near junctions',
          'Check mirrors, signal, check blind spot before moving out',
          'Give cyclists at least 1.5 meters clearance',
          "Don't cut in too soon - leave good gap",
          "If unsure, don't overtake - wait for better opportunity",
          'Maintain speed when being overtaken',
          'Abort overtake if situation changes - drop back safely',
        ],
      ),
      StudyTopic(
        title: 'Reversing and Parking',
        content: '''
Reversing maneuvers require skill and careful observation. Take your time and be prepared to stop.

GENERAL REVERSING RULES

Observation:
- Look mainly through rear window
- Turn your body to see properly
- Use mirrors as secondary aid
- Check all around before starting
- Keep checking while reversing

Control:
- Go slowly - walking pace maximum
- Be ready to stop instantly
- Use clutch for speed control (manual)
- Use brake and accelerator gently (automatic)

Safety:
- If unsure, get out and look
- Watch for pedestrians, especially children
- Give way to other traffic
- Stop if anyone approaches

REVERSING IN STRAIGHT LINE

Procedure:
1. Check all around before starting
2. Select reverse gear
3. Release handbrake
4. Look over left shoulder mainly
5. Keep speed very slow
6. Make small steering corrections
7. Check mirrors periodically
8. Stop if anything approaches

Steering when reversing:
- Steering works opposite in mind (wheel left, back goes left)
- Make small, early corrections
- Don't over-steer

PARALLEL PARKING

Step by step:
1. Find space 1.5x your car length
2. Signal and stop alongside front car (about 50cm away)
3. Align rear bumpers

4. Check all around
5. Select reverse, begin turning wheel fully LEFT
6. Reverse slowly, watching rear corner

7. When at 45 degrees to curb
8. Straighten wheel
9. Continue reversing

10. When front corner clears rear of front car
11. Turn wheel fully RIGHT
12. Continue reversing

13. When parallel to curb
14. Straighten wheel
15. Adjust position

Tips:
- Go very slowly
- Keep checking all around
- Aim to be within 30cm of curb
- Don't mount the curb

REVERSE BAY PARKING

Method:
1. Position car perpendicular to parking bays
2. When shoulder aligns with first line of target bay
3. Turn wheel fully toward the bay
4. Reverse slowly while checking all around
5. Straighten when centered in bay
6. Continue until fully in

Alternative - drive in forward:
- Often easier if space allows
- Drive past bay, turn in
- May need to reverse to straighten

THREE-POINT TURN

Procedure:
1. Check mirrors and signal
2. Move forward slowly, turn wheel fully RIGHT
3. Stop before curb

4. Check around, select reverse
5. Reverse slowly, turn wheel fully LEFT
6. Stop before curb

7. Check around, select forward
8. Turn wheel right, drive forward
9. Complete turn

Tips:
- Don't hit either curb
- Go slowly
- Keep checking for traffic
- May need more points if road narrow

TIPS FOR ALL PARKING

Preparation:
- Adjust mirrors for parking
- Consider using reversing camera if available
- Go slowly - no rush

Space selection:
- Choose easiest space if options
- Bigger spaces are easier
- Avoid spaces near obstacles

Exiting:
- Check all around before opening doors
- Check for cyclists before opening driver door
- Reverse out slowly with checks
''',
        keyPoints: [
          'Look mainly through rear window when reversing',
          'Go at walking pace maximum',
          'Get out and look if unsure',
          'For parallel parking, align rear bumpers to start',
          'Aim to be within 30cm of curb',
          'Keep checking all around throughout maneuvers',
          'Three-point turn: forward right, reverse left, forward right',
          'Check for cyclists before opening door',
        ],
      ),
      StudyTopic(
        title: 'Intersections and Turns',
        content: '''
Intersections are high-risk areas where most urban accidents occur. Careful observation and positioning are essential.

APPROACHING INTERSECTIONS

MSM/PSL routine:
- Mirrors: Check what's behind
- Signal: Indicate intention
- Maneuver: Make your turn

Or:
- Position: Get in correct lane
- Speed: Adjust for junction
- Look: Check thoroughly

Early preparation:
- Read signs well ahead
- Get in correct lane early
- Don't change lanes at last moment
- Reduce speed in good time

TYPES OF INTERSECTIONS

Controlled (signals/signs):
- Traffic lights
- Stop signs
- Give way signs
- Follow the controls
- Still check even when clear

Uncontrolled (no signs):
- Most dangerous type
- Give way to traffic from right
- Proceed with extreme caution
- Slow down significantly

T-Junctions:
- Traffic on main road has priority
- You must give way when joining
- Check both directions thoroughly
- Don't block main road

Crossroads:
- Four approaches
- Complex traffic patterns
- Extra caution needed
- Watch for traffic from all directions

SCANNING AT INTERSECTIONS

The proper scan pattern:
- Left, center, right, then left again
- Look twice in each direction
- Check for motorcycles specifically
- Watch for pedestrians

What to look for:
- Vehicles approaching
- Vehicles that may not stop
- Pedestrians crossing
- Cyclists
- Motorcycles (easy to miss)

MAKING LEFT TURNS

Preparation:
- Position left in your lane
- Signal left in good time
- Check mirrors

Execution:
- Turn into first available lane
- Don't cut the corner
- Give way to pedestrians crossing
- Complete turn promptly

MAKING RIGHT TURNS

Preparation:
- Position toward center of road
- Signal right
- Check mirrors and oncoming traffic

At junction:
- Stop if oncoming traffic
- Position to see clearly
- Wait for safe gap

Execution:
- Watch for pedestrians crossing
- Don't cut corner
- Turn into appropriate lane
- Complete promptly

ROUNDABOUTS

Lane selection:
- Left lane: For left turn or straight on
- Right lane: For right turn
- Follow road markings if different

Entering:
- Give way to traffic from right
- Wait for safe gap
- Enter smoothly

In roundabout:
- Keep to your lane
- Don't change lanes unnecessarily
- Watch for vehicles cutting across

Exiting:
- Signal left before your exit
- Check left mirror for cyclists
- Exit smoothly

Mini-roundabouts:
- Same rules apply
- Traffic must go around center
- Large vehicles may need to pass over center

GIVING WAY

At Give Way signs:
- Slow down, prepare to stop
- Give way to traffic on main road
- Proceed when clear

At Stop signs:
- Complete stop required
- Even if road appears clear
- Stop at the line
- Check and proceed when safe

Right of way confusion:
- If unsure, give way
- Don't assume others will stop
- Eye contact can help
- Better to wait than crash
''',
        keyPoints: [
          'MSM: Mirrors, Signal, Maneuver at every junction',
          'Scan pattern: Left, Center, Right, Left again',
          'At uncontrolled junctions, give way to traffic from right',
          'STOP signs require complete stop every time',
          'Position left for left turns, center for right turns',
          'Signal LEFT when exiting roundabout',
          'At roundabouts, give way to traffic from right',
          'Watch specifically for motorcycles - easy to miss',
        ],
      ),
    ],
  );

  static const _cluster6Materials = ClusterStudyMaterial(
    clusterId: 6,
    clusterName: 'Commercial & Public Transport',
    icon: '🚌',
    overview: 'This cluster covers special considerations for commercial and public transport drivers, including professional conduct, customer service, and operating large vehicles safely.',
    topics: [
      StudyTopic(
        title: 'Professional Driver Responsibilities',
        content: '''
Professional drivers have additional responsibilities beyond regular driving. You represent your organization and must maintain high standards.

PROFESSIONAL CONDUCT

Representing your organization:
- Your driving reflects on your employer
- Maintain vehicle appearance
- Dress appropriately
- Be courteous to all road users
- Follow company policies
- Maintain professionalism at all times

Legal requirements:
- Appropriate license class
- Valid medical certificate if required
- Comply with hours of service regulations
- Accurate record keeping
- Vehicle compliance certificates
- Insurance and permits

Personal standards:
- Never drive impaired
- Get adequate rest
- Maintain physical fitness
- Keep license current
- Report health issues that affect driving

VULNERABLE ROAD USERS

Extra responsibility for:

Pedestrians:
- Anticipate their movements
- Give way at all crossings
- Extra care near schools, hospitals, markets
- Watch for children and elderly
- Be patient with slow-moving pedestrians
- Stop well back from crossings

Cyclists:
- Give 1.5 meters minimum when passing
- Don't squeeze past
- Check before turning left
- Be aware of wind effect from large vehicles
- Watch for them at junctions

Motorcyclists:
- Hard to see - check carefully
- They can appear quickly
- Give them space
- Don't crowd them

INTERACTION WITH OTHER ROAD USERS

Communication:
- Clear, early signals
- Use headlight flash to alert presence
- Make eye contact when appropriate
- Acknowledge courtesy from others
- Never use aggressive gestures

Patience and courtesy:
- Don't rush other drivers
- Let others merge
- Give way even when you have priority if safer
- Don't block junctions
- Be calm in difficult situations

Representing the industry:
- Professional drivers set the standard
- Your behavior influences public opinion
- Courteous driving is noticed and appreciated
- Aggressive driving damages reputation

DEALING WITH DIFFICULT SITUATIONS

Aggressive drivers:
- Don't retaliate
- Don't engage
- Let them pass
- Stay calm
- Report if dangerous

Complaints from public:
- Stay professional
- Don't argue
- Listen calmly
- Apologize for inconvenience
- Report to supervisor

Accidents:
- Follow procedures
- Secure scene
- Help injured if possible
- Exchange information
- Report to company and police
- Don't admit liability

HEALTH AND FITNESS

Physical requirements:
- Good vision (with correction if needed)
- Adequate hearing
- Physical ability to control vehicle
- No conditions affecting concentration

Fitness to drive:
- Not impaired by alcohol, drugs, or medication
- Adequately rested
- Not affected by illness
- Mentally fit

Maintaining health:
- Regular exercise
- Healthy diet
- Adequate sleep
- Regular medical checkups
- Manage stress
''',
        keyPoints: [
          'Your driving represents your organization',
          'Hold appropriate license class for vehicle',
          'Give cyclists 1.5 meters when passing',
          'Never retaliate to aggressive drivers',
          'Make eye contact to confirm awareness',
          'Never drive impaired or fatigued',
          'Report health issues that affect driving',
          'Stay calm and professional in all situations',
        ],
      ),
      StudyTopic(
        title: 'Public Passenger Transport',
        content: '''
Public passenger transport operators have additional responsibilities for passenger safety and comfort.

PASSENGER SAFETY RESPONSIBILITIES

Before journey:
- Vehicle clean and safe
- All safety equipment present
- Emergency exits clear and marked
- First aid kit accessible
- Fire extinguisher available
- Seatbelts available and working

During boarding:
- Stop completely at designated stops
- Open doors only when safe
- Wait for passengers to board
- Assist those who need help
- Ensure passengers seated/holding on before moving

During journey:
- Smooth acceleration and braking
- Safe speeds at all times
- Clear announcements of stops
- Monitor passenger behavior
- Watch for passengers wishing to alight

At stops:
- Stop at designated points
- Stop completely before opening doors
- Wait for all passengers to alight
- Check all clear before moving

ACCESSIBILITY

Assisting passengers with special needs:
- Elderly passengers: Extra time, offer assistance
- Passengers with disabilities: Use accessibility features
- Passengers with children: Help with strollers/prams
- Visually impaired: Announce stops clearly
- Hearing impaired: Visual information where possible

Accessibility features:
- Know how to use ramps/lifts
- Understand priority seating
- Know location of accessibility features
- Be patient and helpful

EMERGENCY PROCEDURES

Know and practice:
- Emergency stop procedures
- Evacuation procedures
- Emergency exit operation
- Fire extinguisher use
- First aid basics
- Communication with control center

In emergency:
- Stay calm
- Reassure passengers
- Follow procedures
- Communicate with control
- Assist passengers to safety
- Don't risk lives unnecessarily

DEALING WITH DIFFICULT PASSENGERS

De-escalation techniques:
- Stay calm and professional
- Lower your voice
- Don't argue
- Listen to concerns
- Don't take personally
- Call for assistance if needed

When to involve authorities:
- Violence or threat of violence
- Criminal activity
- Serious disruption to service
- Unable to resolve safely
- Always prioritize safety

Fare disputes:
- Know company policy
- Stay calm
- Explain politely
- Don't escalate
- Report incidents

SCHEDULES AND TIMEKEEPING

Balancing safety and schedule:
- Safety always comes first
- Don't rush to catch up
- Report delays to control
- Communicate with passengers about delays
- Never speed or take risks to save time

Professional timekeeping:
- Allow time for pre-trip checks
- Know your route
- Anticipate delays
- Keep to schedule where safe
- Dont skip required breaks
''',
        keyPoints: [
          'Safety always comes first - never rush for schedule',
          'Stop completely before opening doors',
          'Wait for passengers to be seated before moving',
          'Know how to operate all accessibility features',
          'Know emergency and evacuation procedures',
          'Stay calm with difficult passengers',
          'Call for assistance rather than escalate',
          'Announce stops clearly for all passengers',
        ],
      ),
      StudyTopic(
        title: 'Customer Service Excellence',
        content: '''
Good customer service is essential for public transport. Passengers deserve to be treated with respect and courtesy.

PRINCIPLES OF CUSTOMER SERVICE

The customer service mindset:
- Passengers are customers, not inconveniences
- They have chosen your service
- Positive experiences create loyal customers
- Bad experiences spread quickly
- Your attitude makes the difference

Basic principles:
- Treat everyone with respect
- Be patient and understanding
- Be helpful and informative
- Take pride in your service
- Represent your company well

GREETING AND COMMUNICATION

First impressions:
- Greet passengers pleasantly
- Make eye contact
- Smile when appropriate
- Be approachable

Communication:
- Speak clearly and politely
- Use appropriate volume
- Avoid jargon
- Be patient with questions
- Provide accurate information

Announcements:
- Clear and audible
- In good time
- Relevant information only
- Repeat if necessary

PROVIDING ASSISTANCE

Helping passengers:
- Offer help to those who need it
- Assist with luggage when possible
- Give directions and information
- Help with accessibility needs
- Be patient with slow-moving passengers

Information provision:
- Know your routes
- Know connection options
- Provide fare information
- Advise on best options
- Admit when you don't know (and find out)

HANDLING COMPLAINTS

When receiving complaints:
1. Listen without interrupting
2. Show you understand their concern
3. Apologize for inconvenience (not admitting fault)
4. Explain what can be done
5. Take action or refer appropriately
6. Thank them for feedback

Staying professional:
- Don't take complaints personally
- Don't argue or become defensive
- Don't blame others
- Focus on solution
- Report serious complaints to supervisor

SERVICE RECOVERY

When things go wrong:
- Acknowledge the problem
- Apologize sincerely
- Explain what happened (briefly)
- Say what you'll do
- Follow through

Turning complaints into opportunities:
- Good handling creates loyalty
- Shows you care
- Improves future service
- Builds reputation

PASSENGER EXPECTATIONS

What passengers want:
- Safe journey
- Reliable, on-time service
- Clean, comfortable vehicle
- Courteous driver
- Clear information
- Fair treatment

Meeting expectations:
- Consistency is key
- Small courtesies matter
- Professionalism always
- Handle problems well
- Make every journey positive
''',
        keyPoints: [
          'Treat all passengers with respect and courtesy',
          'Greet passengers pleasantly - first impressions matter',
          'Listen to complaints without interrupting',
          'Apologize for inconvenience without admitting fault',
          'Know your routes and be able to give information',
          'Offer help to those who need it',
          'Stay professional even when passengers are difficult',
          'Small courtesies make a big difference to passenger experience',
        ],
      ),
      StudyTopic(
        title: 'Commercial Vehicle Operations',
        content: '''
Operating commercial vehicles requires additional knowledge due to their size, weight, and handling characteristics.

COMMERCIAL VEHICLE CHARACTERISTICS

Size and weight:
- Much longer than cars
- Much heavier (affects braking)
- Higher center of gravity
- Different weight distribution

Handling differences:
- Wider turning radius
- Off-tracking (rear wheels follow tighter path)
- Longer stopping distances
- More affected by wind
- May sway on corners

Visibility:
- Large blind spots
- Higher cab gives different perspective
- Mirrors essential
- May not see vehicles close by

AIR BRAKE SYSTEMS

How they work:
- Use compressed air instead of hydraulic fluid
- Require air pressure to build before driving
- Drain moisture regularly
- Spring brakes for parking

Checks:
- Allow pressure to build before moving
- Check for leaks (listen)
- Test brakes before journey
- Know warning signs

Air brake operation:
- Slight lag compared to hydraulic brakes
- Apply smoothly
- Allow for reaction time
- Pump brakes can exhaust air supply

LOAD MANAGEMENT

Weight limits:
- Know your vehicle's limits
- Check axle weights
- Don't overload
- Weight affects handling and braking

Load distribution:
- Distribute evenly
- Secure properly
- Center of gravity affects stability
- Heavy items low and centered

Securing loads:
- Use appropriate restraints
- Check during journey
- Loose loads are dangerous
- Cover if necessary

MANEUVERING LARGE VEHICLES

Turning:
- Wide turns required
- Watch for off-tracking
- May need to swing out
- Check mirrors constantly

Reversing:
- Use helper if available
- Go very slowly
- Check all around constantly
- Rear visibility limited

Parking:
- Choose suitable spaces
- Consider exit strategy
- Watch for overhead obstacles
- Secure properly

HOURS OF SERVICE

Legal requirements:
- Maximum driving hours per day
- Required rest breaks
- Daily and weekly limits
- Record keeping requirements

Importance:
- Prevents fatigue
- Legal requirement
- Safety critical
- Maintain accurate records

JOURNEY PLANNING

Pre-trip:
- Know your route
- Check for restrictions (weight, height)
- Identify safe stopping places
- Plan breaks
- Check weather

Route considerations:
- Low bridges and weight limits
- Road width
- Turning space
- Parking availability

Documentation:
- License
- Vehicle registration
- Insurance
- Permits
- Load documentation
- Logbook
''',
        keyPoints: [
          'Commercial vehicles take much longer to stop',
          'Air brakes need pressure to build before moving',
          'Know your vehicles weight and height limits',
          'Off-tracking means rear wheels follow tighter path',
          'Check and secure loads before and during journey',
          'Follow hours of service regulations strictly',
          'Plan routes for bridges, width, and weight restrictions',
          'Use helper when reversing if available',
        ],
      ),
    ],
  );
}
