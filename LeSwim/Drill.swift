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
        )
    ]
}
