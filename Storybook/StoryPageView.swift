//
//  StoryPageView.swift
//  Storybook
//
//  Created by Tyler Sams on 5/1/26.
//

import Foundation
import SwiftUI

struct StoryPageView: View {
    @ObservedObject var viewModel: StoryViewModel
    @State private var textIndex = 0
    @State private var offset:CGFloat = 0
    @State private var isRevealed = false
    
    var body: some View {
        GeometryReader { geo in
            let page = viewModel.pages[viewModel.currentPageIndex]
            let width = geo.size.width
            
            VStack(spacing: 20) {
                
                ZStack {
                    Image(page.imageName2)
                        .resizable()
                        .scaledToFit()
                        .frame(height: geo.size.height * 0.4)
                    
                    Image(page.imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(height: geo.size.height * 0.4)
                        .offset(x: offset)
                        .gesture(
                            DragGesture()
                                .onChanged { value in
                                    if value.translation.width < 0 {
                                        offset = value.translation.width
                                    }
                                }
                                .onEnded { value in
                                    if value.translation.width < -width * 0.3 {
                                        withAnimation(.easeOut) {
                                            offset = -width
                                            isRevealed = true
                                            
                                        }
                                    } else {
                                        withAnimation {
                                            offset = 0
                                        }
                                    }
                                }
                        )
                }
                Text(page.texts[textIndex])
                    .multilineTextAlignment(.center)
                    .padding()
                    .onTapGesture {
                        if textIndex < page.texts.count - 1{
                            withAnimation {
                                textIndex += 1
                            }
                        } else {
                            withAnimation {
                                textIndex = 0
                            }
                        }
                    }
                
                if !isRevealed {
                    Text("Slide to continue")
                        .font(.headline)
                        .foregroundColor(.gray)
                }
                
                
                
            }
            .frame(width: geo.size.width, height: geo.size.height)
            .onChange(of: viewModel.currentPageIndex) {
                textIndex = 0
                offset = 0
                isRevealed = false
            }
        }
    }
}
