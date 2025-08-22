//
//  ContentView.swift
//  News
//
//  Created by Isha Nailwal on 13/04/25.
//

import SwiftUI

struct ContentView: View {
    
    @ObservedObject var networkManager =  NetworkManager()
    
    var body: some View {
        NavigationView {
            List(networkManager.posts) { post in
                NavigationLink(destination: DetailView(url: post.url)){
                    HStack{
                        Text(String(post.points))
                        Text(post.title)
                    }
                }
            }
            .navigationTitle("News")
        }
        .onAppear {
            self.networkManager.fetchData()
        }
    }
}

#Preview {
    ContentView()
}
