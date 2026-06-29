//
//  LogoView.swift
//  Slot Machine
//
//  Created by Arjun Rana on 04/06/26.
//

import SwiftUI

struct LogoView: View {
    var body: some View {
        Image("gfx-slot-machine").resizable().scaledToFit().frame(minWidth: 256 , idealWidth: 300 , maxWidth: 30 , minHeight: 112 , idealHeight: 130 , maxHeight: 140 , alignment: .center).padding(.horizontal).layoutPriority(1).modifier(ShadowModifier())
    }
}

#Preview {
    LogoView()
}
