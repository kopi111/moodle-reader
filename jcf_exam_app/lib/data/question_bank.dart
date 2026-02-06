import '../models/question.dart';

class QuestionBank {
  static List<Cluster> getClusters() {
    return [
      // Cluster 1: Traffic Rules & Road Awareness
      Cluster(
        id: 1,
        name: 'Traffic Rules & Road Awareness',
        description: 'Traffic control systems, road features, risk factors, and driving principles',
        icon: '🚦',
        tests: [
          Test(
            id: 1,
            name: 'Traffic Control Systems',
            description: 'Rules and regulations of traffic control',
            questions: _cluster1Test1Questions,
          ),
          Test(
            id: 2,
            name: 'Road Features & Signs',
            description: 'Road features and traffic control devices',
            questions: _cluster1Test2Questions,
          ),
          Test(
            id: 3,
            name: 'Risk Factors & Driving Principles',
            description: 'Understanding risk and driving principles',
            questions: _cluster1Test3Questions,
          ),
        ],
      ),
      // Cluster 2: Vehicle Behavior & Road Users
      Cluster(
        id: 2,
        name: 'Vehicle Behavior & Road Users',
        description: 'Vehicle driving behavior, cooperation with road users, stress management',
        icon: '🚗',
        tests: [
          Test(
            id: 1,
            name: 'Vehicle Driving Behavior',
            description: 'Understanding vehicle behavior',
            questions: _cluster2Test1Questions,
          ),
          Test(
            id: 2,
            name: 'Cooperating with Road Users',
            description: 'Interacting with other road users',
            questions: _cluster2Test2Questions,
          ),
          Test(
            id: 3,
            name: 'Stress & Conflict Management',
            description: 'Managing stress while driving',
            questions: _cluster2Test3Questions,
          ),
        ],
      ),
      // Cluster 3: Safety & Emergency Procedures
      Cluster(
        id: 3,
        name: 'Safety & Emergency Procedures',
        description: 'Fatigue management, accident procedures, safety standards',
        icon: '🛡️',
        tests: [
          Test(
            id: 1,
            name: 'Fatigue Management',
            description: 'Managing fatigue while driving',
            questions: _cluster3Test1Questions,
          ),
          Test(
            id: 2,
            name: 'Accident Procedures',
            description: 'Emergency and accident procedures',
            questions: _cluster3Test2Questions,
          ),
          Test(
            id: 3,
            name: 'Safety Standards',
            description: 'Safety standards in driving',
            questions: _cluster3Test3Questions,
          ),
        ],
      ),
      // Cluster 4: Vehicle Inspection & Preparation
      Cluster(
        id: 4,
        name: 'Vehicle Inspection & Preparation',
        description: 'Vehicle inspection, environmental driving, pre-driving activities',
        icon: '🔧',
        tests: [
          Test(
            id: 1,
            name: 'Vehicle Inspection',
            description: 'Inspecting a motor vehicle',
            questions: _cluster4Test1Questions,
          ),
          Test(
            id: 2,
            name: 'Environmental Driving',
            description: 'Operating vehicle sustainably',
            questions: _cluster4Test2Questions,
          ),
          Test(
            id: 3,
            name: 'Pre-Driving Activities',
            description: 'Preparation before driving',
            questions: _cluster4Test3Questions,
          ),
        ],
      ),
      // Cluster 5: Driving Skills & Maneuvers
      Cluster(
        id: 5,
        name: 'Driving Skills & Maneuvers',
        description: 'Night driving, overtaking, defensive driving, parking exercises',
        icon: '🎯',
        tests: [
          Test(
            id: 1,
            name: 'Night Driving & Overtaking',
            description: 'Night driving skills',
            questions: _cluster5Test1Questions,
          ),
          Test(
            id: 2,
            name: 'Defensive Driving',
            description: 'Defensive driving techniques',
            questions: _cluster5Test2Questions,
          ),
          Test(
            id: 3,
            name: 'Parking & Reversing',
            description: 'Parking and reversing exercises',
            questions: _cluster5Test3Questions,
          ),
        ],
      ),
      // Cluster 6: Commercial & Public Transport
      Cluster(
        id: 6,
        name: 'Commercial & Public Transport',
        description: 'Public transport operation, commercial vehicles, customer service',
        icon: '🚌',
        tests: [
          Test(
            id: 1,
            name: 'Public Transport Operations',
            description: 'Operating public transport',
            questions: _cluster6Test1Questions,
          ),
          Test(
            id: 2,
            name: 'Commercial Vehicles',
            description: 'Commercial vehicle knowledge',
            questions: _cluster6Test2Questions,
          ),
          Test(
            id: 3,
            name: 'Customer Service',
            description: 'Customer service skills',
            questions: _cluster6Test3Questions,
          ),
        ],
      ),
    ];
  }

  // CLUSTER 1 - TEST 1: Traffic Control Systems
  static final List<Question> _cluster1Test1Questions = [
    Question(
      question: 'What does a red traffic light indicate?',
      options: ['Proceed with caution', 'Stop completely', 'Slow down', 'Speed up'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When approaching a yellow/amber traffic light, you should:',
      options: ['Speed up to pass', 'Stop if safe to do so', 'Ignore it', 'Flash your headlights'],
      correctAnswer: 1,
    ),
    Question(
      question: 'A green traffic light means:',
      options: ['Stop', 'Proceed if the way is clear', 'Slow down', 'Reverse'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What is the purpose of road markings?',
      options: ['Decoration only', 'Guide and regulate traffic', 'For racing', 'None of the above'],
      correctAnswer: 1,
    ),
    Question(
      question: 'A solid white line on your side of the road means:',
      options: ['You may overtake', 'You should not cross it', 'Speed limit zone', 'Parking area'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What does a flashing red light at a railway crossing mean?',
      options: ['Proceed slowly', 'Stop - train approaching', 'Speed up', 'Honk your horn'],
      correctAnswer: 1,
    ),
    Question(
      question: 'The purpose of a STOP sign is to:',
      options: ['Slow down', 'Come to a complete stop', 'Speed up', 'Park'],
      correctAnswer: 1,
    ),
    Question(
      question: 'A YIELD sign requires you to:',
      options: ['Stop completely always', 'Give way to other traffic', 'Speed up', 'Ignore other vehicles'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What color are warning signs typically?',
      options: ['Red', 'Yellow/Orange', 'Blue', 'Green'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Speed limit signs are what type of sign?',
      options: ['Warning signs', 'Regulatory signs', 'Guide signs', 'Information signs'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When a traffic officer is directing traffic, you should:',
      options: ['Follow traffic lights', 'Follow the officer\'s directions', 'Proceed as normal', 'Stop indefinitely'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What does a broken white center line mean?',
      options: ['No passing', 'Passing permitted when safe', 'Road edge', 'Parking zone'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Pedestrian crossings are indicated by:',
      options: ['Yellow lines', 'Zebra stripes', 'Red circles', 'Blue arrows'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What should you do at a flashing yellow light?',
      options: ['Stop completely', 'Proceed with caution', 'Speed up', 'Turn around'],
      correctAnswer: 1,
    ),
    Question(
      question: 'No Entry signs are:',
      options: ['Advisory', 'Regulatory', 'Warning', 'Informational'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What is the legal speed limit in built-up areas in Jamaica (unless otherwise posted)?',
      options: ['30 km/h', '50 km/h', '80 km/h', '100 km/h'],
      correctAnswer: 1,
    ),
    Question(
      question: 'A roundabout sign indicates:',
      options: ['Stop ahead', 'Circular intersection ahead', 'Dead end', 'Hospital nearby'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When entering a roundabout, give way to:',
      options: ['Traffic on your right', 'Traffic on your left', 'No one', 'Pedestrians only'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What does a school zone sign indicate?',
      options: ['Hospital area', 'Reduce speed - children present', 'Speed up zone', 'Parking available'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Traffic regulations exist to:',
      options: ['Make driving difficult', 'Ensure safety for all road users', 'Generate revenue', 'Slow down traffic'],
      correctAnswer: 1,
    ),
  ];

  // CLUSTER 1 - TEST 2: Road Features & Signs
  static final List<Question> _cluster1Test2Questions = [
    Question(
      question: 'What feature warns drivers of a sharp curve ahead?',
      options: ['Speed bump', 'Curve warning sign', 'Traffic light', 'Crosswalk'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Rumble strips are designed to:',
      options: ['Improve appearance', 'Alert drowsy drivers', 'Increase speed', 'Mark parking spots'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What is the purpose of a median?',
      options: ['Parking space', 'Separate opposing traffic', 'Pedestrian area', 'Bus stop'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Road shoulders are used for:',
      options: ['Regular driving', 'Emergency stops', 'Overtaking', 'Racing'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What does a diamond-shaped sign typically indicate?',
      options: ['Regulatory information', 'Warning', 'Direction', 'Speed limit'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Blue signs usually provide:',
      options: ['Warnings', 'Information and services', 'Regulations', 'Speed limits'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Green signs typically indicate:',
      options: ['Danger', 'Direction and distance', 'Stop', 'Yield'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What is the purpose of a chevron sign?',
      options: ['Speed limit', 'Indicate sharp curve direction', 'Hospital ahead', 'Parking available'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Delineator posts are used to:',
      options: ['Mark speed limits', 'Outline road edges', 'Indicate bus stops', 'Show parking areas'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What does a sign with an arrow pointing down mean?',
      options: ['Go underground', 'Keep in lane indicated', 'Speed up', 'Turn around'],
      correctAnswer: 1,
    ),
    Question(
      question: 'A sign showing two arrows in opposite directions indicates:',
      options: ['One-way street', 'Two-way traffic', 'No entry', 'Dead end'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What feature helps drain water from the road surface?',
      options: ['Speed bumps', 'Road camber/crown', 'Traffic lights', 'Road signs'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Cat\'s eyes (road studs) are used to:',
      options: ['Decorate the road', 'Improve visibility at night', 'Mark parking', 'Slow traffic'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What color are cat\'s eyes in the center of the road?',
      options: ['Red', 'White', 'Green', 'Yellow'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Red cat\'s eyes indicate:',
      options: ['Center line', 'Edge of carriageway', 'Intersection', 'Speed bump'],
      correctAnswer: 1,
    ),
    Question(
      question: 'A hatched area on the road means:',
      options: ['Parking zone', 'Do not enter', 'Speed zone', 'Bus stop'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What does a sign with a picture of a truck indicate?',
      options: ['No trucks', 'Truck route or warning', 'Parking for trucks', 'Truck wash ahead'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Double yellow lines at the road edge indicate:',
      options: ['Parking allowed', 'No stopping or waiting', 'Loading zone', 'Bus lane'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What is the purpose of a cattle grid?',
      options: ['Slow vehicles', 'Prevent livestock crossing', 'Drainage', 'Speed measurement'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Advisory speed signs are:',
      options: ['Legally enforceable', 'Recommended speeds', 'Minimum speeds', 'Maximum speeds only'],
      correctAnswer: 1,
    ),
  ];

  // CLUSTER 1 - TEST 3: Risk Factors & Driving Principles
  static final List<Question> _cluster1Test3Questions = [
    Question(
      question: 'What is the main cause of road accidents?',
      options: ['Vehicle defects', 'Human error', 'Road conditions', 'Weather'],
      correctAnswer: 1,
    ),
    Question(
      question: 'The two-second rule is used to:',
      options: ['Measure speed', 'Maintain safe following distance', 'Time traffic lights', 'Calculate fuel'],
      correctAnswer: 1,
    ),
    Question(
      question: 'In wet conditions, you should increase your following distance to:',
      options: ['Two seconds', 'Three seconds', 'Four seconds or more', 'One second'],
      correctAnswer: 2,
    ),
    Question(
      question: 'What increases risk when driving?',
      options: ['Proper rest', 'Using seatbelts', 'Distracted driving', 'Following speed limits'],
      correctAnswer: 2,
    ),
    Question(
      question: 'Alcohol affects driving by:',
      options: ['Improving reaction time', 'Impairing judgment and coordination', 'Increasing alertness', 'Improving vision'],
      correctAnswer: 1,
    ),
    Question(
      question: 'The legal blood alcohol limit for driving in Jamaica is:',
      options: ['0.00%', '0.08%', '0.05%', '0.10%'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Using a mobile phone while driving:',
      options: ['Is safe if experienced', 'Is illegal and dangerous', 'Is only dangerous at high speed', 'Is acceptable in traffic'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Tailgating is dangerous because:',
      options: ['It saves fuel', 'It reduces stopping distance available', 'It improves visibility', 'It is comfortable'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Speed contributes to accidents by:',
      options: ['Reducing stopping distance', 'Increasing stopping distance needed', 'Improving control', 'Decreasing impact force'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Young drivers are at higher risk because:',
      options: ['Better eyesight', 'Less experience and maturity', 'Faster reflexes', 'Better hearing'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What should you do if you feel tired while driving?',
      options: ['Open windows and continue', 'Stop and rest', 'Increase speed', 'Drink coffee and continue'],
      correctAnswer: 1,
    ),
    Question(
      question: 'The "Smith System" of driving emphasizes:',
      options: ['Speed', 'Looking ahead and being aware', 'Following closely', 'Aggressive driving'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Defensive driving means:',
      options: ['Driving aggressively', 'Anticipating hazards and taking precautions', 'Following too closely', 'Ignoring other drivers'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Night driving increases risk because:',
      options: ['Roads are better', 'Visibility is reduced', 'Less traffic', 'Speed limits change'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Driving in heavy rain requires:',
      options: ['Faster speeds', 'Reduced speed and increased distance', 'Normal driving', 'Using high beams'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What is "highway hypnosis"?',
      options: ['Falling asleep at the wheel', 'Drowsy, trance-like state from monotonous driving', 'Fear of highways', 'Road rage'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Seatbelts reduce the risk of:',
      options: ['Speeding tickets', 'Serious injury or death', 'Fuel consumption', 'Car theft'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Road rage can lead to:',
      options: ['Faster arrival', 'Accidents and confrontations', 'Better driving', 'Reduced stress'],
      correctAnswer: 1,
    ),
    Question(
      question: 'The best way to handle an aggressive driver is to:',
      options: ['Challenge them', 'Avoid engagement and stay calm', 'Speed up', 'Honk repeatedly'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Maintaining your vehicle reduces:',
      options: ['Driving pleasure', 'Risk of breakdown and accidents', 'Fuel efficiency', 'Vehicle value'],
      correctAnswer: 1,
    ),
  ];

  // CLUSTER 2 - TEST 1: Vehicle Driving Behavior
  static final List<Question> _cluster2Test1Questions = [
    Question(
      question: 'What affects a vehicle\'s stopping distance?',
      options: ['Color of vehicle', 'Speed, road conditions, and brakes', 'Radio volume', 'Number of passengers'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Understeer occurs when:',
      options: ['Rear wheels lose grip', 'Front wheels lose grip and vehicle goes wide', 'Brakes fail', 'Engine stalls'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Oversteer occurs when:',
      options: ['Front wheels lose grip', 'Rear wheels lose grip and vehicle rotates', 'Vehicle stops suddenly', 'Vehicle accelerates'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When accelerating, weight transfers to the:',
      options: ['Front wheels', 'Rear wheels', 'Left side', 'Right side'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When braking, weight transfers to the:',
      options: ['Rear wheels', 'Front wheels', 'Left side', 'Right side'],
      correctAnswer: 1,
    ),
    Question(
      question: 'ABS (Anti-lock Braking System) prevents:',
      options: ['Acceleration', 'Wheel lock-up during braking', 'Steering', 'Engine failure'],
      correctAnswer: 1,
    ),
    Question(
      question: 'On a wet road, the risk of aquaplaning increases with:',
      options: ['Lower speed', 'Higher speed', 'Better tires', 'Lower water depth'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Tire tread depth affects:',
      options: ['Vehicle color', 'Grip and water displacement', 'Fuel type', 'Engine performance'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Under-inflated tires can cause:',
      options: ['Better grip', 'Poor handling and increased wear', 'Faster speed', 'Better fuel economy'],
      correctAnswer: 1,
    ),
    Question(
      question: 'A vehicle\'s center of gravity affects:',
      options: ['Color', 'Stability during turns', 'Radio reception', 'Window tinting'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Higher loads raise the center of gravity, which:',
      options: ['Improves stability', 'Reduces stability', 'Has no effect', 'Improves braking'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When cornering, you should:',
      options: ['Accelerate into the turn', 'Brake during the turn', 'Reduce speed before the turn', 'Close your eyes'],
      correctAnswer: 2,
    ),
    Question(
      question: 'Smooth steering inputs help:',
      options: ['Waste fuel', 'Maintain vehicle control', 'Increase wear', 'Nothing'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Engine braking is useful for:',
      options: ['Faster acceleration', 'Controlling speed on descents', 'Parking', 'Reversing'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Cadence braking is used when:',
      options: ['Vehicle has ABS', 'Vehicle does not have ABS', 'Parking', 'Accelerating'],
      correctAnswer: 1,
    ),
    Question(
      question: 'The friction circle concept relates to:',
      options: ['Tire grip available for combined actions', 'Fuel consumption', 'Engine power', 'Steering wheel size'],
      correctAnswer: 0,
    ),
    Question(
      question: 'Threshold braking involves:',
      options: ['Pumping brakes', 'Braking at maximum without locking', 'Not braking', 'Only rear braking'],
      correctAnswer: 1,
    ),
    Question(
      question: 'On gravel roads, you should:',
      options: ['Maintain high speed', 'Reduce speed and increase following distance', 'Brake hard', 'Ignore conditions'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Vehicle dynamics change with:',
      options: ['Day of the week', 'Load, speed, and road conditions', 'Driver\'s mood', 'Music playing'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Progressive braking means:',
      options: ['Sudden hard braking', 'Gradually increasing brake pressure', 'No braking', 'Only engine braking'],
      correctAnswer: 1,
    ),
  ];

  // CLUSTER 2 - TEST 2: Cooperating with Road Users
  static final List<Question> _cluster2Test2Questions = [
    Question(
      question: 'When should you give way to pedestrians?',
      options: ['Never', 'At crossings and when they have right of way', 'Only at traffic lights', 'Only in school zones'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Cyclists should be given how much space when overtaking?',
      options: ['As little as possible', 'At least 1-1.5 meters', 'No space needed', '5 meters'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When approaching a bus that is picking up passengers:',
      options: ['Speed up and pass', 'Slow down and be prepared to stop', 'Honk continuously', 'Flash headlights'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Large vehicles need more space because:',
      options: ['They are heavier and have longer stopping distances', 'They are prettier', 'Drivers prefer space', 'No reason'],
      correctAnswer: 0,
    ),
    Question(
      question: 'When a vehicle indicates to change lanes, you should:',
      options: ['Speed up to block', 'Allow them to merge safely', 'Honk your horn', 'Flash your lights'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Motorcyclists are vulnerable because:',
      options: ['They are faster', 'They are less visible and unprotected', 'They obey all rules', 'They have more wheels'],
      correctAnswer: 1,
    ),
    Question(
      question: 'At a pedestrian crossing, you must:',
      options: ['Speed up', 'Stop for pedestrians waiting to cross', 'Honk for them to move', 'Ignore them'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When following a motorcycle in wet weather:',
      options: ['Follow closely', 'Increase following distance', 'Overtake immediately', 'Flash your lights'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Blind spots are areas:',
      options: ['Visible in mirrors', 'Not visible in mirrors', 'In front of the vehicle', 'Under the vehicle'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Before changing lanes, you should:',
      options: ['Just move over', 'Check mirrors and blind spots', 'Close your eyes', 'Speed up'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Using indicators helps:',
      options: ['Nothing', 'Communicate intentions to others', 'Waste electricity', 'Look professional'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When a vehicle is broken down on the road:',
      options: ['Speed past closely', 'Slow down and move over safely', 'Honk at them', 'Stop behind them'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Emergency vehicles with sirens require you to:',
      options: ['Race them', 'Pull over and let them pass', 'Ignore them', 'Follow them closely'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Children near roads require extra caution because:',
      options: ['They are fast', 'They may act unpredictably', 'They always follow rules', 'They are always supervised'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When meeting oncoming traffic on a narrow road:',
      options: ['Speed up', 'Be prepared to stop or give way', 'Flash lights aggressively', 'Close eyes'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Courtesy on the road includes:',
      options: ['Aggressive driving', 'Allowing others to merge', 'Blocking intersections', 'Tailgating'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When driving near horses:',
      options: ['Honk to alert them', 'Pass slowly and quietly', 'Speed past them', 'Rev your engine'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Eye contact with other road users:',
      options: ['Is pointless', 'Helps confirm intentions', 'Is dangerous', 'Should be avoided'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When unsure of another driver\'s intentions:',
      options: ['Assume they will yield', 'Wait and observe', 'Speed up', 'Ignore them'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Sharing the road means:',
      options: ['Only drivers matter', 'All users have rights and responsibilities', 'Pedestrians don\'t matter', 'Cyclists should stay home'],
      correctAnswer: 1,
    ),
  ];

  // CLUSTER 2 - TEST 3: Stress & Conflict Management
  static final List<Question> _cluster2Test3Questions = [
    Question(
      question: 'Stress while driving can cause:',
      options: ['Better focus', 'Poor decision making', 'Improved reactions', 'Calm behavior'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Common signs of driver stress include:',
      options: ['Relaxed muscles', 'Tension, irritability, aggressive behavior', 'Slow heart rate', 'Drowsiness'],
      correctAnswer: 1,
    ),
    Question(
      question: 'To reduce stress while driving:',
      options: ['Drive faster', 'Allow extra time and stay calm', 'Honk frequently', 'Tailgate others'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Road rage is:',
      options: ['Acceptable behavior', 'Aggressive or violent behavior on the road', 'Good driving', 'Professional conduct'],
      correctAnswer: 1,
    ),
    Question(
      question: 'If another driver is aggressive toward you:',
      options: ['Respond aggressively', 'Avoid eye contact and stay calm', 'Speed up', 'Chase them'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Deep breathing while driving helps:',
      options: ['Nothing', 'Reduce stress and tension', 'Increase anger', 'Cause drowsiness'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Running late for an appointment:',
      options: ['Justifies speeding', 'Should not affect safe driving', 'Means ignore all rules', 'Is an emergency'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Listening to calming music while driving:',
      options: ['Is dangerous', 'Can help reduce stress', 'Is illegal', 'Causes accidents'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Personal problems while driving:',
      options: ['Improve focus', 'Can distract from driving', 'Help concentration', 'Are irrelevant'],
      correctAnswer: 1,
    ),
    Question(
      question: 'If you feel very angry while driving, you should:',
      options: ['Express it to other drivers', 'Pull over safely and calm down', 'Drive faster', 'Ignore it'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Conflict on the road is best avoided by:',
      options: ['Being aggressive first', 'Staying calm and not engaging', 'Making gestures', 'Honking'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Accepting mistakes by other drivers:',
      options: ['Is wrong', 'Reduces conflict and stress', 'Is weak', 'Should never happen'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Planning your route before driving:',
      options: ['Wastes time', 'Reduces stress from getting lost', 'Is unnecessary', 'Causes stress'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Chronic stress affects driving by:',
      options: ['Improving skills', 'Reducing concentration and judgment', 'Having no effect', 'Making you safer'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Taking breaks on long journeys:',
      options: ['Wastes time', 'Reduces fatigue and stress', 'Is unnecessary', 'Increases stress'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Assertive driving is:',
      options: ['Aggressive driving', 'Confident but safe driving', 'Timid driving', 'Illegal driving'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Passenger conflict while driving:',
      options: ['Improves driving', 'Can distract the driver', 'Is helpful', 'Should be encouraged'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Dealing with traffic congestion requires:',
      options: ['Aggression', 'Patience and acceptance', 'Speeding', 'Honking'],
      correctAnswer: 1,
    ),
    Question(
      question: 'A positive attitude while driving:',
      options: ['Is pointless', 'Promotes safer driving', 'Causes accidents', 'Is distracting'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When you make a driving mistake:',
      options: ['Blame others', 'Acknowledge it and learn', 'Ignore it', 'Get angry'],
      correctAnswer: 1,
    ),
  ];

  // CLUSTER 3 - TEST 1: Fatigue Management
  static final List<Question> _cluster3Test1Questions = [
    Question(
      question: 'Driver fatigue is most dangerous because:',
      options: ['It makes you hungry', 'It impairs judgment and reaction time', 'It improves focus', 'It helps you relax'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Signs of fatigue include:',
      options: ['Alertness', 'Yawning, heavy eyelids, difficulty concentrating', 'Sharp focus', 'Energy'],
      correctAnswer: 1,
    ),
    Question(
      question: 'The best remedy for fatigue while driving is:',
      options: ['Coffee only', 'Proper sleep before driving', 'Loud music', 'Open windows'],
      correctAnswer: 1,
    ),
    Question(
      question: 'How long should you rest if feeling drowsy?',
      options: ['5 minutes', 'At least 15-20 minutes', '1 minute', 'No need to rest'],
      correctAnswer: 1,
    ),
    Question(
      question: 'On long trips, you should take a break every:',
      options: ['5 hours', '2 hours', '8 hours', 'No breaks needed'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Microsleep is:',
      options: ['Good rest', 'Brief involuntary sleep while driving', 'A type of nap', 'A safety feature'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Which time of day is fatigue-related accidents most common?',
      options: ['Noon', 'Early morning and mid-afternoon', 'Evening', 'All times equally'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Caffeine can:',
      options: ['Permanently cure fatigue', 'Temporarily increase alertness', 'Replace sleep', 'Be dangerous'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Driving after staying awake for 18 hours is similar to:',
      options: ['Normal driving', 'Driving with blood alcohol of 0.05%', 'Improved driving', 'Morning driving'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Before a long journey, you should:',
      options: ['Stay up late packing', 'Get adequate sleep', 'Drink alcohol', 'Skip meals'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Opening the window when tired:',
      options: ['Cures fatigue', 'Only provides temporary relief', 'Is dangerous', 'Is the best solution'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Sharing driving duties on long trips:',
      options: ['Is pointless', 'Helps prevent fatigue', 'Is dangerous', 'Is illegal'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Sleep debt:',
      options: ['Doesn\'t exist', 'Accumulates and affects performance', 'Can be ignored', 'Improves driving'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Heavy meals before driving can:',
      options: ['Increase alertness', 'Cause drowsiness', 'Improve reactions', 'Have no effect'],
      correctAnswer: 1,
    ),
    Question(
      question: 'If you must drive when tired:',
      options: ['Drive faster', 'Take short naps and breaks', 'Drink energy drinks only', 'Ignore the fatigue'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Rumble strips alert drivers who are:',
      options: ['Speeding', 'Drifting due to fatigue', 'Changing lanes', 'Parking'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Circadian rhythm affects:',
      options: ['Vehicle performance', 'Driver alertness levels', 'Fuel consumption', 'Traffic flow'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Sleep disorders like apnea:',
      options: ['Help driving', 'Increase accident risk', 'Are irrelevant', 'Improve alertness'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Medications can cause:',
      options: ['Better driving', 'Drowsiness affecting driving', 'Faster reactions', 'No effects'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Power naps (15-20 minutes) are:',
      options: ['Useless', 'Effective for temporary relief', 'Dangerous', 'Too long'],
      correctAnswer: 1,
    ),
  ];

  // CLUSTER 3 - TEST 2: Accident Procedures
  static final List<Question> _cluster3Test2Questions = [
    Question(
      question: 'At an accident scene, your first priority is:',
      options: ['Move vehicles', 'Ensure safety of all', 'Take photos', 'Call insurance'],
      correctAnswer: 1,
    ),
    Question(
      question: 'If you witness an accident, you should:',
      options: ['Drive away quickly', 'Stop safely and offer assistance', 'Honk your horn', 'Speed past'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When calling emergency services, provide:',
      options: ['Just your name', 'Location, nature of emergency, number of injured', 'Nothing', 'Only your phone number'],
      correctAnswer: 1,
    ),
    Question(
      question: 'A warning triangle should be placed:',
      options: ['On the vehicle', 'At least 45 meters before the scene', 'Inside the vehicle', 'Not used'],
      correctAnswer: 1,
    ),
    Question(
      question: 'If there is a fire, you should:',
      options: ['Stay in vehicle', 'Evacuate everyone and move away', 'Try to extinguish it always', 'Ignore it'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Moving an injured person is:',
      options: ['Always required', 'Only if there is immediate danger', 'Always prohibited', 'Recommended'],
      correctAnswer: 1,
    ),
    Question(
      question: 'At an accident scene, you should NOT:',
      options: ['Call for help', 'Smoke or light flames', 'Help the injured', 'Direct traffic'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Information to exchange after an accident includes:',
      options: ['Nothing', 'Names, license numbers, insurance details', 'Only phone numbers', 'Only vehicle makes'],
      correctAnswer: 1,
    ),
    Question(
      question: 'If someone is bleeding severely:',
      options: ['Ignore it', 'Apply direct pressure with a clean cloth', 'Give them water', 'Move them'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Hazard lights should be used:',
      options: ['When parked illegally', 'To warn of danger or emergency', 'When driving normally', 'Never'],
      correctAnswer: 1,
    ),
    Question(
      question: 'A fire extinguisher in a vehicle should be:',
      options: ['Hidden', 'Easily accessible', 'In the trunk only', 'Not needed'],
      correctAnswer: 1,
    ),
    Question(
      question: 'After an accident, you should:',
      options: ['Leave immediately', 'Stay and provide details', 'Blame others', 'Hide evidence'],
      correctAnswer: 1,
    ),
    Question(
      question: 'First aid kit in vehicles should contain:',
      options: ['Only bandages', 'Various medical supplies', 'Nothing', 'Food'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When approaching an accident scene:',
      options: ['Speed up', 'Slow down and be cautious', 'Ignore it', 'Honk continuously'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Secondary accidents are prevented by:',
      options: ['Ignoring the scene', 'Proper warning and visibility', 'Driving fast', 'No actions needed'],
      correctAnswer: 1,
    ),
    Question(
      question: 'If fuel is leaking:',
      options: ['Smoke is okay', 'Eliminate ignition sources', 'Light a flare', 'It\'s harmless'],
      correctAnswer: 1,
    ),
    Question(
      question: 'CPR should be performed if:',
      options: ['Person is conscious', 'Person is not breathing and has no pulse', 'Person is bleeding', 'Person is moving'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Shock in accident victims can be recognized by:',
      options: ['Alertness', 'Pale skin, rapid breathing, confusion', 'Normal appearance', 'Hunger'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Documentation at an accident scene:',
      options: ['Is unnecessary', 'Helps with claims and investigation', 'Is illegal', 'Should be avoided'],
      correctAnswer: 1,
    ),
    Question(
      question: 'A hit-and-run is:',
      options: ['Legal', 'A serious offense', 'Acceptable', 'Only a minor issue'],
      correctAnswer: 1,
    ),
  ];

  // CLUSTER 3 - TEST 3: Safety Standards
  static final List<Question> _cluster3Test3Questions = [
    Question(
      question: 'Seatbelts should be worn:',
      options: ['Only on highways', 'At all times when the vehicle is moving', 'Only by the driver', 'Only in the back'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Child car seats are required for:',
      options: ['All passengers', 'Children under appropriate age/weight', 'Adults only', 'No one'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Airbags are most effective when:',
      options: ['Used alone', 'Combined with seatbelts', 'Not used', 'Windows are open'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Head restraints prevent:',
      options: ['Speeding', 'Whiplash injuries', 'Theft', 'Nothing'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Safe following distance depends on:',
      options: ['Vehicle color', 'Speed and conditions', 'Time of day only', 'Nothing'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Mirrors should be adjusted:',
      options: ['While driving', 'Before starting the vehicle', 'Never', 'Only once'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Blind spot checks are:',
      options: ['Unnecessary', 'Important when changing lanes', 'Only for beginners', 'Dangerous'],
      correctAnswer: 1,
    ),
    Question(
      question: 'The two-second rule should be increased in:',
      options: ['Good conditions', 'Poor weather or road conditions', 'Light traffic', 'Never'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Speed limits are:',
      options: ['Suggestions', 'Maximum legal speeds', 'Minimum speeds', 'Irrelevant'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Safe cornering requires:',
      options: ['High speed', 'Appropriate speed and smooth steering', 'Braking in the corner', 'Acceleration'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Vehicle maintenance affects:',
      options: ['Only appearance', 'Safety and performance', 'Nothing', 'Only fuel economy'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Worn tires are dangerous because:',
      options: ['They look bad', 'They reduce grip, especially in wet', 'They are noisy', 'They save fuel'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Brake lights alert:',
      options: ['No one', 'Drivers behind you', 'Pedestrians only', 'Only emergency services'],
      correctAnswer: 1,
    ),
    Question(
      question: 'A safety inspection checks:',
      options: ['Only exterior', 'Critical safety components', 'Only the engine', 'Only wheels'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Proper seating position helps:',
      options: ['Look good', 'Control the vehicle safely', 'Nothing', 'Sleep better'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Carrying unsecured loads is:',
      options: ['Safe', 'Dangerous - items can become projectiles', 'Recommended', 'Comfortable'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Driving with defective lights is:',
      options: ['Acceptable', 'Illegal and dangerous', 'Only a minor issue', 'Fine at night'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Safe overtaking requires:',
      options: ['Speed only', 'Clear visibility and space', 'Honking', 'Tailgating first'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Emergency braking should be:',
      options: ['Gentle', 'Firm and controlled', 'Avoided', 'Used often'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Safe driving in fog requires:',
      options: ['High beams', 'Low beams and reduced speed', 'Normal speed', 'No lights'],
      correctAnswer: 1,
    ),
  ];

  // CLUSTER 4 - TEST 1: Vehicle Inspection
  static final List<Question> _cluster4Test1Questions = [
    Question(
      question: 'Before driving, you should check:',
      options: ['Nothing', 'Tires, lights, mirrors, and fluid levels', 'Only the radio', 'Only the fuel'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Minimum legal tire tread depth is approximately:',
      options: ['0.5mm', '1.6mm', '5mm', '10mm'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Oil level should be checked:',
      options: ['Never', 'Regularly with engine off and cool', 'Only when oil light comes on', 'While driving'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Brake fluid should be:',
      options: ['Dark and dirty', 'Clear or slightly yellow', 'Red', 'Green'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Windshield washer fluid:',
      options: ['Is optional', 'Should be maintained for clear visibility', 'Is only for cleaning', 'Can be water only'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Coolant level should be checked:',
      options: ['When engine is hot', 'When engine is cold', 'Never', 'Only in summer'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Worn brake pads are indicated by:',
      options: ['Better braking', 'Squealing or grinding noise', 'Quieter braking', 'No change'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Battery terminals should be:',
      options: ['Corroded', 'Clean and tight', 'Loose', 'Wet'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Headlight alignment affects:',
      options: ['Nothing', 'Visibility and glare for others', 'Speed', 'Fuel economy'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Power steering fluid low may cause:',
      options: ['Easier steering', 'Difficult steering and noise', 'Better handling', 'No change'],
      correctAnswer: 1,
    ),
    Question(
      question: 'The horn should be:',
      options: ['Disconnected', 'Working for emergencies', 'Used constantly', 'Optional'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Windshield wipers should be:',
      options: ['Cracked and worn', 'In good condition for clear visibility', 'Optional', 'Metal'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Fuel gauge should be checked:',
      options: ['Never', 'Before and during journeys', 'Only when empty', 'Monthly'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Warning lights on dashboard indicate:',
      options: ['Decoration', 'Systems that need attention', 'Nothing important', 'Only low fuel'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Tire pressure should be checked:',
      options: ['Never', 'Regularly when tires are cold', 'Only when flat', 'Yearly'],
      correctAnswer: 1,
    ),
    Question(
      question: 'The exhaust system should be:',
      options: ['Noisy', 'Free of leaks and damage', 'Rusty', 'Optional'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Seatbelts should be checked for:',
      options: ['Color', 'Proper function and condition', 'Length only', 'Nothing'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Under-hood inspection includes checking:',
      options: ['Only the engine', 'Belts, hoses, and fluid levels', 'Nothing', 'Only battery'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Brake pedal should feel:',
      options: ['Soft and spongy', 'Firm', 'Hard to press', 'Loose'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Pre-trip inspection helps:',
      options: ['Waste time', 'Prevent breakdowns and accidents', 'Nothing', 'Increase fuel use'],
      correctAnswer: 1,
    ),
  ];

  // CLUSTER 4 - TEST 2: Environmental Driving
  static final List<Question> _cluster4Test2Questions = [
    Question(
      question: 'Eco-driving helps:',
      options: ['Increase pollution', 'Reduce fuel consumption and emissions', 'Speed up', 'Nothing'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Smooth acceleration and braking:',
      options: ['Uses more fuel', 'Saves fuel and reduces wear', 'Is slower', 'Is dangerous'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Idling for long periods:',
      options: ['Saves fuel', 'Wastes fuel and pollutes', 'Is required', 'Helps the engine'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Proper tire pressure:',
      options: ['Doesn\'t matter', 'Improves fuel efficiency', 'Wastes fuel', 'Is only for safety'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Air conditioning:',
      options: ['Uses no extra fuel', 'Increases fuel consumption', 'Improves efficiency', 'Is always off'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Removing roof racks when not in use:',
      options: ['Increases drag', 'Reduces drag and saves fuel', 'Is pointless', 'Is dangerous'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Higher speeds generally:',
      options: ['Save fuel', 'Use more fuel due to air resistance', 'Have no effect', 'Improve efficiency'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Anticipating traffic flow:',
      options: ['Wastes fuel', 'Helps maintain steady speed and saves fuel', 'Is impossible', 'Is dangerous'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Using cruise control on highways:',
      options: ['Uses more fuel', 'Can improve fuel efficiency', 'Is dangerous', 'Should be avoided'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Regular vehicle maintenance:',
      options: ['Is expensive and pointless', 'Keeps vehicles efficient and clean', 'Increases emissions', 'Is optional'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Carrying excess weight:',
      options: ['Improves handling', 'Increases fuel consumption', 'Saves fuel', 'Has no effect'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Planning routes:',
      options: ['Wastes time', 'Can reduce mileage and fuel use', 'Is unnecessary', 'Is dangerous'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Gentle braking allows:',
      options: ['More fuel use', 'Energy recovery in hybrids', 'Nothing', 'Faster stops'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Shifting to higher gears early:',
      options: ['Damages engine', 'Reduces fuel consumption', 'Is dangerous', 'Uses more fuel'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Vehicle emissions contribute to:',
      options: ['Clean air', 'Air pollution and climate change', 'Better weather', 'Nothing'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Warming up a modern vehicle:',
      options: ['Requires 10 minutes', 'Requires only 30 seconds to a minute', 'Is not needed', 'Takes an hour'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Coasting in neutral:',
      options: ['Saves fuel', 'Is unsafe and may not save fuel', 'Is recommended', 'Is illegal'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Open windows at high speed:',
      options: ['Save fuel', 'Create drag and use more fuel', 'Are safer', 'Cool the engine'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Carpooling:',
      options: ['Increases pollution', 'Reduces vehicles on road and emissions', 'Is inconvenient only', 'Is illegal'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Choosing environmentally friendly vehicles:',
      options: ['Costs more only', 'Reduces environmental impact', 'Is pointless', 'Is required'],
      correctAnswer: 1,
    ),
  ];

  // CLUSTER 4 - TEST 3: Pre-Driving Activities
  static final List<Question> _cluster4Test3Questions = [
    Question(
      question: 'Before entering the vehicle, check:',
      options: ['Nothing', 'Area around vehicle for obstacles', 'Only mirrors', 'Only inside'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Adjusting the seat should:',
      options: ['Be done while driving', 'Be done before starting', 'Not be done', 'Be done by others'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Mirrors should be adjusted to:',
      options: ['See inside the car', 'Minimize blind spots', 'Look good', 'See the sky'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Seatbelt should be fastened:',
      options: ['After starting to drive', 'Before starting the vehicle', 'Only on highways', 'Never'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Before starting the engine, ensure:',
      options: ['Windows are dirty', 'Vehicle is in Park/Neutral', 'Handbrake is off', 'Lights are off'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Walk-around inspection checks:',
      options: ['Nothing important', 'Tires, lights, leaks, damage', 'Only color', 'Only windows'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Head restraint should be:',
      options: ['As low as possible', 'Level with the top of your head', 'Removed', 'Tilted forward'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Distance from steering wheel should:',
      options: ['Be as close as possible', 'Allow slight bend in elbows', 'Be arm\'s length away', 'Touch your chest'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Checking fuel level prevents:',
      options: ['Accidents', 'Running out of fuel', 'Speeding', 'Parking issues'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Windshield cleanliness affects:',
      options: ['Speed', 'Visibility', 'Fuel economy', 'Radio reception'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Dashboard warning lights should be:',
      options: ['Ignored', 'Checked at startup', 'Covered', 'Always on'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Loose items in vehicle:',
      options: ['Are fine', 'Should be secured', 'Help with weight', 'Are required'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Mobile phone should be:',
      options: ['In hand', 'Secured and not used while driving', 'On your lap', 'Always visible'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Climate controls should be set:',
      options: ['While driving', 'Before or when safely stopped', 'By passengers only', 'Never'],
      correctAnswer: 1,
    ),
    Question(
      question: 'GPS/navigation should be:',
      options: ['Programmed while driving', 'Set before driving', 'Never used', 'Hidden'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Checking doors are properly closed ensures:',
      options: ['Style', 'Safety', 'Speed', 'Nothing'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Before reversing, you should:',
      options: ['Just go', 'Check all around for obstacles', 'Close eyes', 'Speed up'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Time management before driving helps:',
      options: ['Nothing', 'Reduce rushing and stress', 'Increase speed', 'Waste time'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Planning the route involves:',
      options: ['Guessing', 'Knowing directions and alternatives', 'Driving randomly', 'Following others'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Mental preparation for driving includes:',
      options: ['Being distracted', 'Being focused and alert', 'Being tired', 'Being angry'],
      correctAnswer: 1,
    ),
  ];

  // CLUSTER 5 - TEST 1: Night Driving & Overtaking
  static final List<Question> _cluster5Test1Questions = [
    Question(
      question: 'Night driving is more dangerous because:',
      options: ['Roads are better', 'Visibility is reduced', 'Less traffic', 'Cars work better'],
      correctAnswer: 1,
    ),
    Question(
      question: 'High beams should be used:',
      options: ['Always', 'On unlit roads with no oncoming traffic', 'In cities', 'When following closely'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When oncoming traffic approaches, you should:',
      options: ['Keep high beams', 'Switch to low beams', 'Flash lights', 'Close eyes'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Night vision takes time to:',
      options: ['Decrease', 'Adjust after being in light', 'Improve with age', 'Stay the same'],
      correctAnswer: 1,
    ),
    Question(
      question: 'At night, drive at speeds that allow:',
      options: ['Maximum speed', 'Stopping within visible distance', 'Faster than day', 'Same as day always'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Clean headlights improve:',
      options: ['Nothing', 'Light output and visibility', 'Speed', 'Fuel economy'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When being overtaken at night:',
      options: ['Speed up', 'Maintain speed and position', 'Brake suddenly', 'Flash lights'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Before overtaking, ensure:',
      options: ['Nothing', 'Clear road ahead and behind', 'Horn is working', 'Windows are down'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Overtaking on curves is:',
      options: ['Recommended', 'Dangerous and often illegal', 'Safe', 'Required'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When overtaking at night, use:',
      options: ['High beams until beside vehicle', 'Low beams when beside/passing', 'No lights', 'Only fog lights'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Safe overtaking requires:',
      options: ['Speed only', 'Clear visibility, space, and time', 'Tailgating first', 'Honking'],
      correctAnswer: 1,
    ),
    Question(
      question: 'After overtaking, return to lane when:',
      options: ['Immediately', 'When you can see overtaken vehicle in mirror', 'After 5 minutes', 'Never'],
      correctAnswer: 1,
    ),
    Question(
      question: 'At night, watch for:',
      options: ['Nothing special', 'Pedestrians and cyclists without lights', 'Only other cars', 'Only trucks'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Fatigue is more common at night because:',
      options: ['It\'s not', 'Body\'s natural sleep cycle', 'Roads are smoother', 'Cars are quieter'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Dashboard lights at night should be:',
      options: ['Maximum brightness', 'Dimmed to reduce glare', 'Off', 'Flashing'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When blinded by oncoming lights:',
      options: ['Look at them', 'Look to the left edge of road', 'Close eyes', 'Flash back'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Overtaking requires acceleration:',
      options: ['None', 'To pass quickly and safely', 'To show off', 'Slowly'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Do not overtake when:',
      options: ['Road is clear', 'Near intersections, crossings, or when unsure', 'In open country', 'On highways'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Animal hazards increase at night especially at:',
      options: ['Noon', 'Dawn and dusk', 'Midnight', 'Afternoon'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Reflective clothing helps:',
      options: ['Nothing', 'Pedestrians be seen at night', 'Drivers sleep', 'Vehicles go faster'],
      correctAnswer: 1,
    ),
  ];

  // CLUSTER 5 - TEST 2: Defensive Driving
  static final List<Question> _cluster5Test2Questions = [
    Question(
      question: 'Defensive driving means:',
      options: ['Aggressive driving', 'Anticipating hazards and driving safely', 'Slow driving', 'Defensive behavior'],
      correctAnswer: 1,
    ),
    Question(
      question: 'The key elements of defensive driving include:',
      options: ['Speed', 'Awareness, anticipation, and space management', 'Aggression', 'Luck'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Scanning the road means:',
      options: ['Staring ahead', 'Looking far ahead and checking mirrors regularly', 'Looking at the dashboard', 'Closing eyes'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Space cushion refers to:',
      options: ['Seat cushion', 'Safe distance around your vehicle', 'Air bags', 'Parking space'],
      correctAnswer: 1,
    ),
    Question(
      question: 'What-if thinking helps:',
      options: ['Nothing', 'Prepare for potential hazards', 'Cause worry', 'Slow you down'],
      correctAnswer: 1,
    ),
    Question(
      question: 'At intersections, defensive drivers:',
      options: ['Speed through', 'Look both ways even when light is green', 'Ignore signals', 'Close eyes'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When another driver makes a mistake:',
      options: ['Get angry', 'Stay calm and avoid the situation', 'Retaliate', 'Honk repeatedly'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Leaving an escape route means:',
      options: ['Having a way out', 'Leaving your car', 'Running away', 'Nothing'],
      correctAnswer: 0,
    ),
    Question(
      question: 'In parking lots, defensive drivers:',
      options: ['Speed up', 'Drive slowly and watch for pedestrians', 'Ignore others', 'Park anywhere'],
      correctAnswer: 1,
    ),
    Question(
      question: 'SIPDE stands for:',
      options: ['Stop, Inspect, Park, Drive, Exit', 'Scan, Identify, Predict, Decide, Execute', 'Speed, Increase, Pass, Drive, End', 'None of the above'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Identifying potential hazards helps:',
      options: ['Nothing', 'Take early action to avoid them', 'Increase speed', 'Cause accidents'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When following large vehicles:',
      options: ['Follow closely', 'Stay back for better visibility', 'Honk continuously', 'Flash lights'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Eye contact with other drivers:',
      options: ['Is useless', 'Helps confirm they see you', 'Is dangerous', 'Should be avoided'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Using signals early:',
      options: ['Is pointless', 'Gives others time to react', 'Is confusing', 'Uses battery'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Defensive drivers assume other drivers will:',
      options: ['Always be safe', 'Possibly make mistakes', 'Follow all rules', 'Never err'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Checking mirrors should be done:',
      options: ['Only when parking', 'Every few seconds', 'Once per trip', 'Never'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Stale green lights require:',
      options: ['Speeding up', 'Caution as they may change', 'Stopping', 'Ignoring'],
      correctAnswer: 1,
    ),
    Question(
      question: 'In adverse conditions, defensive drivers:',
      options: ['Drive normally', 'Adjust speed and distance', 'Speed up', 'Ignore conditions'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Avoiding distractions helps:',
      options: ['Nothing', 'Maintain focus on driving', 'Increase boredom', 'Slow you down'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Defensive driving reduces:',
      options: ['Enjoyment', 'Accident risk', 'Speed', 'Attention'],
      correctAnswer: 1,
    ),
  ];

  // CLUSTER 5 - TEST 3: Parking & Reversing
  static final List<Question> _cluster5Test3Questions = [
    Question(
      question: 'Before reversing, you should:',
      options: ['Just go', 'Check all mirrors and look behind', 'Close eyes', 'Speed up'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When parallel parking, you should:',
      options: ['Park far from curb', 'End up close to and parallel with curb', 'Park at an angle', 'Double park'],
      correctAnswer: 1,
    ),
    Question(
      question: 'In perpendicular parking, enter the space:',
      options: ['At high speed', 'At a 90-degree angle slowly', 'Diagonally', 'Backwards only'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Three-point turn is used to:',
      options: ['Park', 'Turn around in a narrow space', 'Reverse', 'Speed up'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When reversing, turn the wheel in the direction you want the back to go:',
      options: ['Opposite direction', 'Same direction', 'Don\'t steer', 'Random'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Parking on a hill with curb, front wheels should:',
      options: ['Point straight', 'Turn toward curb (downhill) or away (uphill)', 'Be removed', 'Be locked'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Always engage the parking brake when:',
      options: ['Never', 'Parking the vehicle', 'Driving', 'Reversing'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Reference points help with:',
      options: ['Nothing', 'Judging vehicle position', 'Speed', 'Fuel economy'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When leaving a parallel parking space:',
      options: ['Accelerate quickly', 'Check traffic and proceed slowly', 'Just go', 'Honk'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Angle parking typically requires:',
      options: ['Reversing in', 'Driving in at an angle', 'Parallel parking', 'Double parking'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Speed when parking should be:',
      options: ['Fast', 'Slow and controlled', 'Moderate', 'Doesn\'t matter'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Reverse cameras are:',
      options: ['Replacements for looking', 'Aids, but not replacements', 'Mandatory', 'Useless'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When parking, leave enough space for:',
      options: ['Nothing', 'Doors to open and traffic', 'Only your car', 'Speed'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Parking in disabled spaces without permit is:',
      options: ['Acceptable', 'Illegal', 'Sometimes okay', 'Encouraged'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Before opening door after parking:',
      options: ['Just open', 'Check for traffic and cyclists', 'Honk', 'Wait indefinitely'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Parking too close to an intersection:',
      options: ['Is fine', 'May block visibility and is often illegal', 'Is required', 'Helps traffic'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When reversing for extended distances:',
      options: ['Use mirrors only', 'Turn and look behind', 'Close eyes', 'Speed up'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Parking sensors alert you to:',
      options: ['Nothing', 'Objects close to the vehicle', 'Speed', 'Fuel level'],
      correctAnswer: 1,
    ),
    Question(
      question: 'After parking, remember to:',
      options: ['Leave engine running', 'Turn off engine and secure vehicle', 'Leave in gear', 'Leave lights on'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Practice makes parking:',
      options: ['Harder', 'Easier and more accurate', 'Impossible', 'Unnecessary'],
      correctAnswer: 1,
    ),
  ];

  // CLUSTER 6 - TEST 1: Public Transport Operations
  static final List<Question> _cluster6Test1Questions = [
    Question(
      question: 'Public transport drivers have responsibility for:',
      options: ['Cargo only', 'Passenger safety and comfort', 'Speed only', 'Nothing extra'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Loading and unloading passengers should be done:',
      options: ['Anywhere', 'At designated stops safely', 'While moving', 'In traffic lanes'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Passenger capacity limits exist for:',
      options: ['Profit', 'Safety reasons', 'No reason', 'Comfort only'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Disabled passengers require:',
      options: ['No consideration', 'Extra assistance and accommodation', 'Faster boarding', 'No boarding'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Driving smoothly in public transport:',
      options: ['Wastes time', 'Ensures passenger comfort and safety', 'Is unnecessary', 'Uses more fuel'],
      correctAnswer: 1,
    ),
    Question(
      question: 'In an emergency, the driver must:',
      options: ['Panic', 'Remain calm and guide passengers', 'Leave first', 'Ignore it'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Schedules should be:',
      options: ['Ignored', 'Followed while maintaining safety', 'Always exceeded', 'Made up'],
      correctAnswer: 1,
    ),
    Question(
      question: 'When passengers are standing:',
      options: ['Drive aggressively', 'Drive more smoothly', 'Speed up', 'Brake hard'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Emergency exits must be:',
      options: ['Blocked', 'Clear and functional', 'Locked', 'Hidden'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Communication with passengers should be:',
      options: ['Avoided', 'Clear and professional', 'Rude', 'Ignored'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Fare collection should not:',
      options: ['Happen', 'Distract from safe driving', 'Be accurate', 'Be honest'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Knowledge of routes helps:',
      options: ['Nothing', 'Provide accurate service', 'Confuse passengers', 'Save time'],
      correctAnswer: 1,
    ),
    Question(
      question: 'First aid knowledge for drivers is:',
      options: ['Unnecessary', 'Important for emergencies', 'Optional', 'Illegal'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Vehicle inspection for public transport should be:',
      options: ['Skipped', 'More thorough due to passenger responsibility', 'Less important', 'Done yearly'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Dealing with difficult passengers requires:',
      options: ['Aggression', 'Patience and professionalism', 'Ignoring them', 'Physical force'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Public transport vehicles must meet:',
      options: ['No standards', 'Strict safety and regulatory standards', 'Only appearance standards', 'Speed standards'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Luggage and belongings should be:',
      options: ['Ignored', 'Stored safely', 'Left anywhere', 'Thrown out'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Reporting incidents and defects is:',
      options: ['Optional', 'Required', 'Unnecessary', 'Bad'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Rest periods for drivers are:',
      options: ['Unnecessary', 'Important for safe operation', 'A waste of time', 'Optional'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Professional appearance:',
      options: ['Doesn\'t matter', 'Reflects on the service', 'Is unimportant', 'Should be ignored'],
      correctAnswer: 1,
    ),
  ];

  // CLUSTER 6 - TEST 2: Commercial Vehicles
  static final List<Question> _cluster6Test2Questions = [
    Question(
      question: 'Commercial vehicles require additional:',
      options: ['Nothing', 'Training and licensing', 'Speed', 'Decoration'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Load securement is important to:',
      options: ['Look good', 'Prevent shifting and accidents', 'Increase speed', 'Nothing'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Weight limits exist because:',
      options: ['To annoy drivers', 'Excess weight affects safety and roads', 'No reason', 'For profit'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Air brake systems require:',
      options: ['No knowledge', 'Special training', 'Less skill', 'Ignoring'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Longer vehicles need:',
      options: ['Less space', 'More space for turns and stopping', 'Same space', 'No consideration'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Commercial vehicle blind spots are:',
      options: ['Smaller', 'Larger than passenger vehicles', 'The same', 'Non-existent'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Pre-trip inspections for commercial vehicles are:',
      options: ['Optional', 'Legally required', 'Unnecessary', 'A waste'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Hazardous materials require:',
      options: ['Normal handling', 'Special training and placards', 'No care', 'Speed'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Hours of service regulations prevent:',
      options: ['Working', 'Driver fatigue', 'Earnings', 'Nothing'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Log books are used to:',
      options: ['Start fires', 'Record driving hours and rest', 'Nothing', 'Track fuel'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Coupling and uncoupling trailers:',
      options: ['Is simple', 'Requires proper procedure', 'Can be done carelessly', 'Is automatic'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Wide load signs indicate:',
      options: ['Normal load', 'Oversized cargo requiring caution', 'Fast vehicle', 'Light load'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Commercial vehicle brakes:',
      options: ['Work the same', 'Have different characteristics', 'Are simpler', 'Don\'t exist'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Rollover risk in commercial vehicles is:',
      options: ['Lower', 'Higher, especially with high loads', 'The same', 'Non-existent'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Speed governors are used to:',
      options: ['Increase speed', 'Limit maximum speed', 'Nothing', 'Improve fuel'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Commercial driver licenses (CDL) require:',
      options: ['No testing', 'Special testing and standards', 'Basic license only', 'Nothing'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Cargo must be distributed:',
      options: ['Unevenly', 'Evenly for stability', 'At the back', 'Anywhere'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Refrigerated vehicles require:',
      options: ['No monitoring', 'Temperature monitoring', 'Speed', 'Nothing special'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Escort vehicles are used when:',
      options: ['Always', 'For oversized or special loads', 'Never', 'For all trucks'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Commercial vehicle insurance:',
      options: ['Is optional', 'Is required and often higher', 'Is cheaper', 'Doesn\'t exist'],
      correctAnswer: 1,
    ),
  ];

  // CLUSTER 6 - TEST 3: Customer Service
  static final List<Question> _cluster6Test3Questions = [
    Question(
      question: 'Good customer service includes:',
      options: ['Rudeness', 'Politeness and helpfulness', 'Ignoring customers', 'Aggression'],
      correctAnswer: 1,
    ),
    Question(
      question: 'First impressions are:',
      options: ['Unimportant', 'Important for customer satisfaction', 'Irrelevant', 'Bad'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Handling complaints requires:',
      options: ['Arguing', 'Listening and addressing concerns', 'Ignoring', 'Aggression'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Professional language:',
      options: ['Is unnecessary', 'Creates positive interactions', 'Is boring', 'Should be avoided'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Punctuality shows:',
      options: ['Nothing', 'Respect for customers\' time', 'Lack of care', 'Weakness'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Helping elderly or disabled passengers:',
      options: ['Is optional', 'Is part of good service', 'Should be avoided', 'Is illegal'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Maintaining vehicle cleanliness:',
      options: ['Is unimportant', 'Enhances customer experience', 'Wastes time', 'Is unnecessary'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Clear communication helps:',
      options: ['Confusion', 'Customers understand service', 'Nothing', 'Create problems'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Knowing local information:',
      options: ['Is pointless', 'Helps assist passengers', 'Is unnecessary', 'Wastes time'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Patience with customers:',
      options: ['Is weak', 'Is a valuable skill', 'Should be avoided', 'Is unprofessional'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Personal grooming for drivers:',
      options: ['Is irrelevant', 'Affects customer perception', 'Should be ignored', 'Is optional'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Resolving problems quickly:',
      options: ['Is unnecessary', 'Improves satisfaction', 'Takes too long', 'Is bad'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Going the extra mile means:',
      options: ['Driving further', 'Exceeding expectations', 'Doing less', 'Nothing'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Cultural sensitivity:',
      options: ['Is unnecessary', 'Helps serve diverse customers', 'Is offensive', 'Should be avoided'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Body language in service:',
      options: ['Doesn\'t matter', 'Affects how you are perceived', 'Is unimportant', 'Should be ignored'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Feedback from customers:',
      options: ['Should be ignored', 'Helps improve service', 'Is useless', 'Is always negative'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Safety and service:',
      options: ['Are separate', 'Go together', 'Conflict', 'Don\'t relate'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Repeat customers come from:',
      options: ['Bad service', 'Consistent good service', 'Ignoring them', 'Luck'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Stress management helps:',
      options: ['Nothing', 'Maintain good service', 'Create problems', 'Waste time'],
      correctAnswer: 1,
    ),
    Question(
      question: 'Pride in your work leads to:',
      options: ['Problems', 'Better service delivery', 'Laziness', 'Nothing'],
      correctAnswer: 1,
    ),
  ];
}
