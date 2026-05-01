//
//  ContentView.swift
//  Storybook
//
//  Created by Tyler Sams on 4/30/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = StoryViewModel()
    
    var body: some View {
        VStack {
            StoryPageView(viewModel: viewModel)
            PageControls(viewModel: viewModel)
        }
        .navigationTitle("StoryBook")
    }
}

#Preview {
    ContentView()
}
