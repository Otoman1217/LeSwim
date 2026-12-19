import Foundation

struct Drill: Identifiable {
    let id = UUID()
    let name: String
    let stroke: String
    let focus: String
    let summary: String
    let steps: [String]
}

extension Drill {
    static let samples: [Drill] = [
        Drill(
            name: "Catch-up drill",
            stroke: "Freestyle",
            focus: "Stroke timing and glide",
            summary: "One arm stays extended until the other hand touches it, teaching a longer glide and a more patient stroke.",
            steps: [
                "Push off with both arms extended in front.",
                "Pull with one arm while the other stays out front.",
                "Wait until your pulling hand touches the extended hand.",
                "Switch arms and repeat."
            ]
        ),
        Drill(
            name: "Warming up kicks",
            stroke: "Freestyle",
            focus: "Heating up and acclamting",
            summary: "Kicking the your feet while at the edge of the pool",
            steps: [
                "Have both arms gripping the edge of the pool while facing stomach down towards the water",
                "Make sure you either hold your breath or keep your head above water",
                "Now in position kick the water as if you were swimming",
                "Choose the speed you feel comforable and keep going untill you feel ready or too tired"
            ]
        ),
        Drill(
            name: "Fingertip drag",
            stroke: "Freestyle",
            focus: "High elbow recovery",
            summary: "Dragging your fingertips along the surface during recovery trains a relaxed, high elbow.",
            steps: [
                "Swim freestyle at an easy pace.",
                "As your arm leaves the water, let your fingertips skim the surface.",
                "Keep your elbow higher than your hand throughout."
            ]
        ),
        Drill(
            name: "Kick on your side",
            stroke: "Freestyle",
            focus: "Body position and rotation",
            summary: "Kicking on your side with one arm extended helps you feel a streamlined, rotated body line.",
            steps: [
                "Lie on your side with the bottom arm extended and the top arm resting along your body.",
                "Keep your head down, looking at the bottom, with your ear near your shoulder.",
                "Kick steadily and breathe by rotating your face up.",
                "Switch sides every length."
            ]
        ),
        Drill(
            name: "Single-arm backstroke",
            stroke: "Backstroke",
            focus: "Shoulder rotation and catch",
            summary: "Swimming with one arm while the other rests at your side isolates body roll and prevents over-reaching.",
            steps: [
                    "Float on your back with one arm resting flat against your thigh.",
                    "Stroke continuously with the opposite arm.",
                    "Rotate your shoulders smoothly with each pull while keeping your head still.",
                    "Switch arms halfway down the pool or every length."
            ]
        ),
        Drill(
            name: "2-kick, 1-pull breaststroke",
            stroke: "Breaststroke",
            focus: "Glide and streamline timing",
            summary: "Taking two kicks for every single arm pull forces you to hold your streamline and maximize propulsion from your legs.",
            steps: [
                    "Push off in a tight streamline position.",
                    "Perform one breaststroke pull and breathe.",
                    "Shoot your hands forward into a streamline and execute two full kicks.",
                    "Glide briefly after the second kick before pulling again."
            ]
        ),
        Drill(
            name: "Body dolphin (butterfly kick)",
            stroke: "Butterfly",
            focus: "Core undulation and rhythm",
            summary: "Kick underwater or at the surface with arms at your sides to learn wave-like movement driven from the chest.",
            steps: [
                    "Push off on your stomach with your arms pressed firmly against your sides.",
                    "Press your chest slightly down to initiate a wave motion through your hips.",
                    "Snap your feet down together at the end of each wave.",
                    "Keep your kicks rhythmic and continuous."
                    ]
                ),
        Drill(
            name: "Single-arm backstroke",
            stroke: "Backstroke",
            focus: "Rotation and a steady kick",
            summary: "Swimming with one arm at a time helps you feel hip and shoulder rotation without rushing the stroke.",
            steps: [
                "Kick on your back with one arm resting at your side.",
                "Stroke with the other arm, rotating your shoulder and hip as it enters.",
                "Keep your head still, with your eyes pointed at the ceiling.",
                "Switch arms every length."
            ]
        ),
        Drill(
            name: "Breaststroke pull with a flutter kick",
            stroke: "Breaststroke",
            focus: "Pull timing and body line",
            summary: "Swapping the whip kick for a flutter kick lets you focus on the arm pull and the glide after it.",
            steps: [
                "Push off in a streamlined position.",
                "Sweep your arms out, in, and forward in a small circle.",
                "Flutter kick gently while you do it.",
                "Glide briefly with arms extended before the next pull."
            ]
        ),
        Drill(
            name: "Butterfly kick with arms out",
            stroke: "Butterfly",
            focus: "Rhythm of the body wave",
            summary: "Kicking with your arms extended teaches the chest-and-hips wave that powers butterfly.",
            steps: [
                "Push off on your stomach with arms extended in front.",
                "Press your chest down slightly, then let your hips rise.",
                "Kick twice for each cycle of the wave, keeping your head loose.",
                "Rest between lengths, since this drill is tiring."
            ]
        ),
        Drill(
            name: "Six-kick rotation",
            stroke: "Backstroke",
            focus: "Body rotation and balance",
            summary: "Holding a side-lying kick before each stroke teaches you to rotate from the hips and stay balanced.",
            steps: [
                "Kick on your back with one arm extended overhead and the other at your side.",
                "Rotate onto the side of your extended arm and hold six kicks.",
                "Stroke with your lower arm and rotate to the other side.",
                "Hold six kicks again, and repeat, keeping your head still."
            ]
        ),
        Drill(
            name: "Double-arm backstroke",
            stroke: "Backstroke",
            focus: "Pull strength and a steady head",
            summary: "Pulling both arms together removes timing from the equation so you can focus on the catch and push.",
            steps: [
                "Start in a streamline on your back.",
                "Pull both arms down and back at the same time.",
                "Finish with your hands by your hips, then recover both arms over the water.",
                "Keep your kick going and your eyes on the ceiling."
            ]
        ),
        Drill(
            name: "Streamline kick on your back",
            stroke: "Backstroke",
            focus: "Kick and body line",
            summary: "Kicking in a tight streamline builds a strong, narrow kick and a stable head position.",
            steps: [
                "Push off on your back with your arms squeezed together overhead.",
                "Kick from your hips with relaxed ankles.",
                "Keep your hips near the surface and your chin slightly tucked.",
                "Breathe steadily and keep your face above the water."
            ]
        ),

        Drill(
            name: "Two kicks, one pull",
            stroke: "Breaststroke",
            focus: "Kick power and timing",
            summary: "Adding an extra kick to each stroke cycle helps you work on the kick, which gives most of your propulsion.",
            steps: [
                "Push off in a streamline.",
                "Do one breaststroke kick while your arms stay extended.",
                "Do a full pull, breathe, and kick again as your arms shoot forward.",
                "Glide before starting the next cycle."
            ]
        ),
        Drill(
            name: "Breaststroke kick on your back",
            stroke: "Breaststroke",
            focus: "Kick technique",
            summary: "Kicking on your back lets you see and feel your knees and feet, so you can fix a kick that's too wide or too deep.",
            steps: [
                "Lie on your back with your arms at your sides or in a streamline.",
                "Bring your heels toward your hips without dropping your knees deep.",
                "Turn your feet outward, then snap your legs around and together.",
                "Pause in a streamline before the next kick."
            ]
        ),
        Drill(
            name: "Pull, breathe, kick, glide",
            stroke: "Breaststroke",
            focus: "Stroke sequence",
            summary: "Saying the sequence out loud as you swim helps lock in the correct order of arms, breath, and legs.",
            steps: [
                "Pull with your arms and lift your head to breathe.",
                "Duck your head as your arms shoot forward.",
                "Kick as your hands finish extending.",
                "Glide until you slow slightly, then start again."
            ]
        ),

        Drill(
            name: "One-arm butterfly",
            stroke: "Butterfly",
            focus: "Arm technique and rhythm",
            summary: "Swimming with one arm at a time lets you concentrate on the pull and recovery while keeping the body wave.",
            steps: [
                "Kick on your stomach with one arm extended and the other doing the stroke.",
                "Breathe to the front or side when your pulling arm finishes.",
                "Recover the arm low over the water.",
                "Do 3 to 6 strokes on each arm, then switch."
            ]
        ),
        Drill(
            name: "Dolphin kick on your back",
            stroke: "Butterfly",
            focus: "Kick from the core",
            summary: "Kicking on your back keeps your face out of the water, so you can focus on a smooth kick that starts at the chest.",
            steps: [
                "Push off on your back in a streamline.",
                "Kick with a wave that starts at your chest and moves through your hips to your toes.",
                "Keep your knees from bending too far.",
                "Stay relaxed, since a stiff body will make the kick feel harder."
            ]
        ),
        Drill(
            name: "Dolphin kick on your side",
            stroke: "Butterfly",
            focus: "Body wave and streamline",
            summary: "Side kicking helps you feel the up-and-down wave without having to breathe or pull.",
            steps: [
                "Push off on your side with your bottom arm extended and your head resting on it.",
                "Kick with a wave through your body, keeping your arm in front.",
                "Keep your hips and legs from drifting apart.",
                "Switch sides every length."
            ]
        ),
        Drill(
            name: "Sculling",
            stroke: "Freestyle",
            focus: "Feel for the water",
            summary: "Small hand movements at the front of the stroke train your hands and forearms to hold water, which is the base of an effective catch.",
            steps: [
                "Float or kick with your arms extended in front.",
                "Move your hands in small in-and-out sweeps, palms angled slightly outward then inward.",
                "Feel pressure on your palms and forearms.",
                "Keep your elbows high and your shoulders relaxed."
            ]
        ),
        Drill(
            name: "Bilateral breathing",
            stroke: "Freestyle",
            focus: "Balanced stroke and breathing",
            summary: "Breathing every third stroke evens out your rotation so you're not favoring one side.",
            steps: [
                "Swim easy freestyle.",
                "Breathe to the right on one stroke cycle, then the left on the next, alternating every three strokes.",
                "Keep one goggle in the water as you turn your head.",
                "Exhale steadily while your face is underwater."
            ]
        ),
        Drill(
            name: "Closed-fist swimming",
            stroke: "Freestyle",
            focus: "Using your forearm in the catch",
            summary: "Swimming with fists makes you pull with your forearm, which teaches a higher elbow and a better catch.",
            steps: [
                "Make loose fists with both hands.",
                "Swim easy freestyle for 25 meters.",
                "Focus on keeping your elbows high and pressing water back with your forearms.",
                "Open your hands and swim 25 meters normally, noticing the difference."
            ]
        ),
        
        Drill(
            name: "Backstroke with a cup of water",
            stroke: "Backstroke",
            focus: "Quiet head and level body",
            summary: "Imagining a cup balanced on your forehead reminds you to keep your head still and your body level.",
            steps: [
                "Swim easy backstroke.",
                "Keep your head steady and your chin slightly tucked.",
                "Let your shoulders and hips rotate while your head stays still.",
                "Aim for a quiet, even kick."
            ]
        ),
        Drill(
            name: "Backstroke hand lead",
            stroke: "Backstroke",
            focus: "Hand entry and reach",
            summary: "Pausing one hand overhead before the next stroke starts helps you enter pinky-first and reach straight.",
            steps: [
                "Kick on your back with one arm extended overhead.",
                "Enter the hand pinky-first, in line with your shoulder.",
                "Pause briefly before starting the pull.",
                "Alternate arms each stroke."
            ]
        ),
        Drill(
            name: "Breaststroke with a dolphin kick",
            stroke: "Breaststroke",
            focus: "Body undulation",
            summary: "Replacing the whip kick with a small dolphin kick helps you feel how your body rises and falls with the pull.",
            steps: [
                "Swim breaststroke arms.",
                "Add a small dolphin kick instead of a whip kick.",
                "Feel your chest rise as you breathe and your hips drive forward.",
                "Return to a normal kick after the drill and compare how your body moves."
            ]
        ),
        Drill(
            name: "Glide timing",
            stroke: "Breaststroke",
            focus: "Streamline and distance per stroke",
            summary: "Counting your strokes per length shows how well you're using your glide.",
            steps: [
                "Count strokes over a 25-meter length.",
                "Try to reduce your count by one without slowing down.",
                "Extend your glide and streamline after each kick.",
                "Repeat and see how low you can get without feeling rushed."
            ]
        ),

        Drill(
            name: "Three-three-three",
            stroke: "Butterfly",
            focus: "Switching between arms",
            summary: "Alternating three strokes of each arm and then full butterfly builds timing and endurance.",
            steps: [
                "Swim three strokes with your right arm, keeping your left extended.",
                "Swim three strokes with your left arm, keeping your right extended.",
                "Swim three strokes of full butterfly.",
                "Repeat, resting if your form breaks down."
            ]
        ),
        Drill(
            name: "Butterfly with fins",
            stroke: "Butterfly",
            focus: "Rhythm and breathing",
            summary: "Short fins give extra propulsion so you can work on timing your arms, kick, and breath.",
            steps: [
                "Put on short training fins.",
                "Swim full butterfly with a breath every second stroke.",
                "Keep your head low and your chin near the water as you breathe.",
                "Stop if your shoulders get sore. Butterfly is hard on them."
            ]
        ),
        Drill(
            name: "Zipper drill",
            stroke: "Freestyle",
            focus: "High elbow recovery",
            summary: "Tracing your thumb up your side during recovery builds a relaxed, high-elbow arm path.",
            steps: [
                "Swim easy freestyle.",
                "As your hand leaves the water, drag your thumb up along your side toward your armpit.",
                "Lead the recovery with your elbow, then reach forward and enter the water.",
                "Keep your shoulders loose and your kick steady."
            ]
        ),
        Drill(
            name: "Head-up freestyle",
            stroke: "Freestyle",
            focus: "Strong catch and high stroke rate",
            summary: "Swimming with your head above water forces a quicker, stronger pull and teaches you to keep your hips up.",
            steps: [
                "Swim freestyle with your head up and eyes forward.",
                "Keep a quick, short stroke and a steady kick.",
                "Hold your chin just above the surface.",
                "Do 12 to 25 meters at a time, since it gets tiring."
            ]
        ),
        Drill(
            name: "Pull buoy freestyle",
            stroke: "Freestyle",
            focus: "Upper-body technique without the kick",
            summary: "A pull buoy holds your hips up, so you can focus on the catch, pull, and rotation.",
            steps: [
                "Hold a pull buoy between your thighs.",
                "Swim freestyle using only your arms.",
                "Rotate from your hips and keep your head still.",
                "Breathe every three strokes to even out your stroke."
            ]
        ),
        Drill(
            name: "Flags-to-wall counting",
            stroke: "Backstroke",
            focus: "Turn and finish awareness",
            summary: "Counting your strokes from the backstroke flags to the wall helps you know where you are without looking.",
            steps: [
                "Swim backstroke toward the wall and note when you pass under the flags.",
                "Count your strokes from the flags to the wall.",
                "Repeat until the count is consistent.",
                "Use that count to know when to turn or touch."
            ]
        ),
        Drill(
            name: "Pull buoy backstroke",
            stroke: "Backstroke",
            focus: "Pull and rotation",
            summary: "A pull buoy lifts your hips so you can focus on a smooth arm stroke and shoulder rotation.",
            steps: [
                "Place a pull buoy between your thighs and lie on your back.",
                "Swim backstroke with arms only.",
                "Rotate your shoulders with each stroke while your head stays still.",
                "Finish each pull with your hand near your thigh."
            ]
        ),
        Drill(
            name: "Arm windmill",
            stroke: "Backstroke",
            focus: "Straight recovery and shoulder mobility",
            summary: "Swinging your arms in a straight line over the water builds a clean recovery.",
            steps: [
                "Kick on your back at an easy pace.",
                "Swing one arm straight up and over, keeping it close to your ear.",
                "Enter the water pinky-first.",
                "Alternate arms, keeping your kick steady."
            ]
        ),
        Drill(
            name: "Kickboard breaststroke kick",
            stroke: "Breaststroke",
            focus: "Kick technique and strength",
            summary: "Holding a kickboard lets you focus on the kick without worrying about the pull or breathing.",
            steps: [
                "Hold a kickboard with your arms extended.",
                "Bring your heels toward your hips, then turn your feet outward.",
                "Snap your legs around and together in a circular motion.",
                "Pause in a streamline before the next kick."
            ]
        ),
        Drill(
            name: "Pull buoy breaststroke",
            stroke: "Breaststroke",
            focus: "Arm pull and timing",
            summary: "A pull buoy keeps your legs still so you can work on a compact, quick pull.",
            steps: [
                "Hold a pull buoy between your thighs.",
                "Sweep your arms out, in, and forward without crossing in front of your shoulders.",
                "Lift your head to breathe at the end of the pull.",
                "Shoot your arms forward and glide briefly."
            ]
        ),
        Drill(
            name: "Underwater pullout",
            stroke: "Breaststroke",
            focus: "Start and turn technique",
            summary: "Practicing the underwater pull and kick after a push-off helps you carry more speed off each wall.",
            steps: [
                "Push off the wall in a tight streamline.",
                "Glide until you start to slow down.",
                "Pull your arms all the way back to your thighs, then recover them to the front.",
                "Do one kick as your hands pass your chest, then surface into your first stroke."
            ]
        ),
        Drill(
            name: "Underwater dolphin kick",
            stroke: "Butterfly",
            focus: "Streamline and kick strength",
            summary: "Kicking underwater in a tight streamline builds a powerful dolphin kick and a better push-off.",
            steps: [
                "Push off the wall in a streamline with your head between your arms.",
                "Kick with a wave starting from your chest through your hips and legs.",
                "Keep your core tight and your ankles loose.",
                "Surface before you run low on breath and start swimming."
            ]
        ),
        Drill(
            name: "Kick-kick-pull",
            stroke: "Butterfly",
            focus: "Timing of the two kicks",
            summary: "Saying the rhythm out loud reinforces one kick as your hands enter and another as they push back.",
            steps: [
                "Swim butterfly at an easy pace.",
                "Think of the first kick as your hands enter the water.",
                "Think of the second kick as your hands push past your hips.",
                "Repeat the rhythm, resting if it falls apart."
            ]
        ),
        Drill(
            name: "Kickboard butterfly kick",
            stroke: "Butterfly",
            focus: "Kick rhythm without pulling",
            summary: "A kickboard lets you practice the body wave and kick without worrying about your arms.",
            steps: [
                "Hold a kickboard with your arms extended.",
                "Do a dolphin kick, pressing your chest down and letting your hips rise.",
                "Keep your head low and relaxed.",
                "Stop and rest if your lower back feels strained."
            ]
        )
        
    ]
}
