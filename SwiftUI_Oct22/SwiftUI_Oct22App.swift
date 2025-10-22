//
//  SwiftUI_Oct22App.swift
//  SwiftUI_Oct22
//
//  Created by Koushik Reddy Kambham on 10/22/25.
//

import SwiftUI

@main
struct SwiftUI_Oct22App: App {
    var body: some Scene {
        WindowGroup {
            ArtView(viewModel: ArtViewModel(networkObj: NetworkManager.shared))
        }
    }
}
