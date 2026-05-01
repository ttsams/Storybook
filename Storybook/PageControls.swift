//
//  PageControls.swift
//  Storybook
//
//  Created by Tyler Sams on 5/1/26.
//
import SwiftUI

struct PageControls: View {
    @ObservedObject var viewModel: StoryViewModel
    
    var body: some View {
        HStack {
            Button("Previous") {
                if viewModel.currentPageIndex > 0 {
                    withAnimation {
                        viewModel.currentPageIndex -= 1
                    }
                }
            }
            .disabled(viewModel.currentPageIndex == 0)
            Spacer()
            
            Button("Next") {
                if viewModel.currentPageIndex < viewModel.pages.count - 1 {
                    withAnimation {
                        viewModel.currentPageIndex += 1
                    }
                }
            }
            .disabled(viewModel.currentPageIndex == viewModel.pages.count - 1)
        }
        .padding()
    }
}
