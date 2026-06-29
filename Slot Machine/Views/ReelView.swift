//
//  ReelView.swift
//  Slot Machine
//
//  Created by Arjun Rana on 05/06/26.
//

import SwiftUI

struct ReelView: View {
    var body: some View {
        Image("gfx-reel").resizable().modifier(ImageModifier())
    }
}

#Preview {
    ReelView().previewLayout(.fixed(width: 220, height: 220))
}
