//
//  StoryViewModel.swift
//  Storybook
//
//  Created by Tyler Sams on 5/1/26.
//

import SwiftUI
import Foundation
import Combine

class StoryViewModel: ObservableObject {
    @Published var currentPageIndex: Int = 0
    @Published var pages: [StoryPage] = [
        StoryPage(title: "page 1", texts: ["Henry woke up very hungry one day."], imageName: "Page1", imageName2: "Page1.2"),
        StoryPage(title: "page 2", texts: ["He thought long and hard about a solution and decided to eat some cookies!"], imageName: "Page2",imageName2: "Page2.2"),
        StoryPage(title: "page 3", texts: ["He ran to the kitchen and enjoyed a nice plate of cookies!"], imageName: "Page3", imageName2: "Page3.2")
    ]
}
