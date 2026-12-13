//
//  RootView.swift
//  AppName
//

import SwiftUI

struct RootView: View {
    var body: some View {
        NavigationStack {
            HomeView()
        }
        .tint(AppTheme.accent)
    }
}
