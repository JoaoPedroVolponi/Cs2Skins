//
//  Cs2SkinsApp.swift
//  Cs2Skins
//
//  Created by João Pedro Volponi on 17/07/26.
//

import SwiftUI

@main
struct Cs2SkinsApp: App {
    @StateObject private var store = SkinsStore()

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                HomeView()
            }
            .tint(.white)
            .preferredColorScheme(.dark)
            .environmentObject(store)
        }
    }
}
