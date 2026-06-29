//
//  Extensions.swift
//  Slot Machine
//
//  Created by Arjun Rana on 04/06/26.
//

import SwiftUI

extension Text {
    func scorelabelStyle() -> Text {
        self.foregroundColor(Color.white).font(.system(size: 10 , weight: .bold , design: .rounded))
    }
    func scoreNumberStyle() -> Text {
        self.font(.system(size: 33 , weight: .heavy , design: .rounded)).foregroundColor(.white)
    }
}
