//
//  StoryPage.swift
//  Storybook
//
//  Created by Tyler Sams on 5/1/26.
//

import Foundation

struct StoryPage: Identifiable {
    let id = UUID()
    let title: String
    let texts: [String]
    let imageName: String
    let imageName2: String
}
