//
//  DetailView.swift
//  News
//
//  Created by Isha Nailwal on 13/04/25.
//

import SwiftUI
import WebKit

struct DetailView: View {
    
    let url: String?
    
    var body: some View {
        WebView(urlString: url)
    }
}

#Preview {
    DetailView(url: "www.google.com")
}
