import SwiftUI

/// General information about screens, blinking and breaks, with sources.
/// Uses cyberpunk glassmorphic cards with neon green/cyan medical accents.
struct MedBayView: View {
    @Binding var isPresented: Bool
    
    private let neonGreen = Color(red: 0.0, green: 0.9, blue: 0.4)
    private let neonCyan = Color(red: 0.0, green: 0.94, blue: 1.0)
    
    private let sources: [(title: String, url: String)] = [
        ("Computer Vision Syndrome (Digital Eye Strain) – EyeWiki, American Academy of Ophthalmology", "https://eyewiki.aao.org/Computer_Vision_Syndrome_(Digital_Eye_Strain)"),
        ("Computer vision syndrome – American Optometric Association", "https://www.aoa.org/healthy-eyes/eye-and-vision-conditions/computer-vision-syndrome"),
        ("The effects of breaks on digital eye strain: Testing the 20-20-20 rule – PubMed", "https://pubmed.ncbi.nlm.nih.gov/35963776/")
    ]
    
    var body: some View {
        ZStack {
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    // Header
                    VStack(spacing: 8) {
                        Image(systemName: "cross.case.fill")
                            .font(.system(size: 32))
                            .foregroundColor(neonGreen)
                            .shadow(color: neonGreen.opacity(0.8), radius: 12)
                        
                        Text("EYE CARE FACTS")
                            .font(.system(size: 24, weight: .black, design: .monospaced))
                            .foregroundColor(neonGreen)
                            .tracking(3)
                            .shadow(color: neonGreen.opacity(0.6), radius: 10)
                        
                        Text("SCREENS, BLINKING AND BREAKS")
                            .font(.system(size: 10, weight: .bold, design: .monospaced))
                            .foregroundColor(.white.opacity(0.4))
                            .tracking(2)
                    }
                    .padding(.top, 40)
                    
                    // Section 1 — Blinking and screens
                    MedBayCard(
                        icon: "eye",
                        iconColor: neonCyan,
                        title: "BLINKING AND SCREENS",
                        content: """
                        A typical blink rate is around 15–20 blinks per minute. Many studies have found \
                        that people blink less, or less completely, while using a screen, though \
                        results vary.
                        
                        Long screen sessions are linked to tired, dry or irritated eyes and blurred \
                        vision. This is often called digital eye strain or computer vision syndrome.
                        """
                    )
                    
                    // Section 2 — How the game uses blinking
                    MedBayCard(
                        icon: "drop.fill",
                        iconColor: neonGreen,
                        title: "BLINKING IN BLINKBREAK",
                        content: """
                        Each blink spreads a fresh layer of tears across the surface of your eye.
                        
                        When face tracking is on, every blink fires your laser, so blinking is part \
                        of the game.
                        """
                    )
                    
                    // Section 3 — The 20-20-20 Rule
                    MedBayCard(
                        icon: "timer",
                        iconColor: .yellow,
                        title: "THE 20-20-20 RULE",
                        content: """
                        Every 20 minutes, look at something about 20 feet away for 20 seconds. \
                        Eye care organizations commonly suggest this for people who use screens.
                        
                        In a small study of 29 computer users, reminders to follow the rule eased \
                        symptoms, but the benefit did not last after the reminders stopped.
                        """
                    )
                    
                    // Sources and disclaimer
                    VStack(alignment: .leading, spacing: 12) {
                        Text("SOURCES")
                            .font(.system(size: 13, weight: .bold, design: .monospaced))
                            .foregroundColor(.white)
                        
                        ForEach(sources, id: \.url) { source in
                            if let url = URL(string: source.url) {
                                Link(destination: url) {
                                    Text(source.title)
                                        .underline()
                                        .multilineTextAlignment(.leading)
                                }
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(neonCyan)
                            }
                        }
                        
                        Text("BlinkBreak is a game, not a medical device. It does not diagnose, treat or prevent any condition, and this information is not medical advice. If you have eye pain or ongoing symptoms, see an eye care professional.")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.white.opacity(0.7))
                            .fixedSize(horizontal: false, vertical: true)
                            .padding(.top, 4)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(20)
                    .background(Color.white.opacity(0.04))
                    .cornerRadius(16)
                    
                    // Close Button
                    Button(action: {
                        UIImpactFeedbackGenerator(style: .light).impactOccurred()
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                            isPresented = false
                        }
                    }) {
                        Text("CLOSE")
                            .font(.system(size: 16, weight: .black, design: .monospaced))
                            .tracking(2)
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 18)
                            .background(
                                LinearGradient(
                                    colors: [neonGreen, neonCyan],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .clipShape(Capsule())
                            .shadow(color: neonGreen.opacity(0.5), radius: 10)
                    }
                    .padding(.horizontal, 30)
                    .padding(.bottom, 50)
                }
                .padding(.horizontal, 20)
            }
        }
        .background(Color.black.ignoresSafeArea())
    }
}

/// Individual glassmorphic knowledge card for the Med-Bay
struct MedBayCard: View {
    let icon: String
    let iconColor: Color
    let title: String
    let content: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(iconColor)
                    .shadow(color: iconColor.opacity(0.6), radius: 6)
                
                Text(title)
                    .font(.system(size: 13, weight: .bold, design: .monospaced))
                    .foregroundColor(.white)
            }
            
            // Divider
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [iconColor.opacity(0.6), iconColor.opacity(0.0)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .frame(height: 1)
            
            Text(content)
                .font(.system(size: 12, weight: .medium, design: .monospaced))
                .foregroundColor(.white.opacity(0.7))
                .lineSpacing(4)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(20)
        .background(Color.white.opacity(0.04))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(iconColor.opacity(0.15), lineWidth: 1)
        )
    }
}

#Preview {
    MedBayView(isPresented: .constant(true))
}
