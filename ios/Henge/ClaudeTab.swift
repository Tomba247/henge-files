import SwiftUI

/// The Claude tab: opens the Claude Code terminal straight away, without going through Mac Apps.
struct ClaudeTabView: View {
    @ObservedObject private var store = MacAppsStore.shared
    @ObservedObject private var session = TerminalSession.shared
    @ObservedObject private var jit = JITCoordinator.shared
    @State private var showTerminal = false
    @State private var jitReady = JITBootstrap.ready
    @AppStorage("terminal.arguments") private var arguments = ""

    private var claude: MacApp? {
        store.apps.first { $0.canRun && ($0.executable as NSString).lastPathComponent.lowercased().hasPrefix("claude") }
    }

    /// Always at the top, so Claude isn't started without JIT by mistake.
    private var jitBar: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 10) {
                Rectangle().fill(jitReady ? Desk.good : Desk.bad).frame(width: 10, height: 10)
                Text(jitReady ? "JIT is ON" : "JIT is OFF")
                    .font(.system(size: 17, weight: .bold, design: .monospaced))
                    .foregroundStyle(jitReady ? Desk.good : Desk.bad)
                Spacer()
                if !jitReady {
                    Button("Turn on JIT") { jit.enable() }
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 12).padding(.vertical, 7)
                        .background(Desk.accent, in: Rectangle())
                }
            }
            if !jitReady {
                Text(JITBootstrap.lastFailure ?? "Turn JIT on before you open Claude. \(jit.automaticDescription)")
                    .font(.system(size: 13)).foregroundStyle(Desk.dim)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background((jitReady ? Desk.good : Desk.bad).opacity(0.10), in: Rectangle())
        .overlay(Rectangle().stroke(jitReady ? Desk.good : Desk.bad, lineWidth: 1))
        .padding(.bottom, 14)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    jitBar
                    if let app = claude {
                        Button(session.started ? "Show Terminal" : jitReady ? "Open Claude" : "Open Claude (JIT is off)") { showTerminal = true }
                            .buttonStyle(DeskButtonStyle(enabled: jitReady || session.started))
                            .disabled(!session.started && henge_tl_ran_program() != 0)
                        Text(!session.started && henge_tl_ran_program() != 0
                             ? "Another program already ran this launch. Quit Henge and open it again to start Claude."
                             : "Starts in Files → Henge → Projects.")
                            .font(.system(size: 13)).foregroundStyle(Desk.dim)
                            .frame(maxWidth: .infinity, alignment: .leading).padding(.top, 8)
                            .fullScreenCover(isPresented: $showTerminal) { MacTerminalView(app: app, arguments: arguments) }
                    } else {
                        Text("Claude Code isn't here yet. Bring it in once through Macs → Mac Apps…, then it opens from this tab.")
                            .font(.system(size: 15)).foregroundStyle(Desk.dim)
                            .frame(maxWidth: .infinity, alignment: .leading).padding(17).deskCard()
                    }
                }
                .padding(.horizontal, 16).padding(.vertical, 12).deskColumn()
            }
            .background(Desk.page)
            .navigationTitle("Claude")
        }
        .onAppear { store.reload() }
        .task {
            while !Task.isCancelled { // JIT can turn on (or be lost) while this tab is open
                jitReady = JITBootstrap.ready
                try? await Task.sleep(nanoseconds: 1_000_000_000)
            }
        }
    }
}
