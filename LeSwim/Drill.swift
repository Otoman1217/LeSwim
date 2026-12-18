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
        )
    ]
}
