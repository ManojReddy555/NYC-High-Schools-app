//
//  SchoolListView.swift
//  NYC high schools
//
//  Created by Manoj Reddy on 07/09/25.
//


import SwiftUI

struct SchoolListView: View {
    @StateObject private var viewModel = SchoolListViewModel()
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading Schools...")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if let error = viewModel.error {
                    Text(error)
                        .foregroundColor(.red)
                        .padding()
                } else {
                    List {
                        ForEach(Array(viewModel.schools.enumerated()), id: \.1.id) { index, school in
                            NavigationLink(destination: SchoolDetailView(school: school)) {
                                Text(school.schoolName)
                                    .font(Font.robotoMedium())
                                    .foregroundColor(.primary)
                                    .padding(.vertical, 8)
                            }
                            .listRowBackground(index % 2 == 0 ? Color(.systemGray6) : Color(.systemBackground))
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("NYC High Schools")
                        .font(.robotoBold(size: 20))
                        .frame(maxWidth: .infinity)
                        .multilineTextAlignment(.center)
                }
            }
            .task {
                await viewModel.fetchSchools()
            }

        }
    }
}





