//
//  gitStarApp.swift
//  gitStar
//

import SwiftUI

@main
struct gitStarApp: App {
    @State private var isLaunching = true
    @State private var startFresh = false   // true = ニューゲーム
    @State private var showPrototype = false  // Arc4 reflog プロトタイプ

    private var prototypeAction: (() -> Void)? {
        #if DEBUG
        return {
            withAnimation(.easeInOut(duration: 0.5)) {
                showPrototype = true
            }
        }
        #else
        return nil
        #endif
    }

    var body: some Scene {
        WindowGroup {
            ZStack {
                if showPrototype {
                    Arc4ReflogPrototype(onExit: {
                        withAnimation(.easeInOut(duration: 0.5)) {
                            showPrototype = false
                        }
                    })
                    .transition(.opacity)
                } else if isLaunching {
                    LaunchView(
                        onContinue: {
                            startFresh = false
                            withAnimation(.easeInOut(duration: 0.6)) { isLaunching = false }
                        },
                        onNewGame: {
                            startFresh = true
                            withAnimation(.easeInOut(duration: 0.6)) { isLaunching = false }
                        },
                        // 開発用プロトタイプの入口はデバッグビルドだけに出す
                        onPrototype: prototypeAction
                    )
                    .transition(.opacity)
                } else {
                    ContentView(
                        startFresh: startFresh,
                        onReturnToTitle: {
                            withAnimation(.easeInOut(duration: 0.6)) {
                                isLaunching = true
                            }
                        }
                    )
                    .transition(.opacity)
                }
            }
            .animation(.easeInOut(duration: 0.6), value: isLaunching)
            .animation(.easeInOut(duration: 0.5), value: showPrototype)
        }
    }
}
