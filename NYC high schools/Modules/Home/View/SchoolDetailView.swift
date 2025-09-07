//
//  SchoolDetailView.swift
//  NYC high schools
//
//  Created by Manoj Reddy on 07/09/25.
//


import SwiftUI

struct SchoolDetailView: View {
    let school: SchoolModel
    @StateObject private var viewModel = SchoolDetailViewModel()
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // School Name - Bold Title
                Text(school.schoolName)
                    .font(.robotoBold(size: 24))
                
                // Overview - Regular font
                if let overview = school.overviewParagraph {
                    Text(overview)
                        .font(Font.robotoRegular(size: 16))
                }
                
                // SAT Score section
                if viewModel.isLoading {
                    ProgressView("Loading SAT Scores...")
                        .font(Font.robotoBold(size: 16))
                } else if let error = viewModel.error {
                    Text(error)
                        .foregroundColor(.red)
                        .font(Font.robotoRegular(size: 16))
                } else if let score = viewModel.satScore {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("SAT Scores")
                                .font(Font.robotoBold(size: 20))
                            
                            (Text("Math: ")
                                .font(Font.robotoRegular(size: 16)) +
                             Text(score.mathScore ?? "N/A")
                                .font(Font.robotoBold(size: 16))
                               
                            )
                            (Text("Reading: ")
                                .font(Font.robotoRegular(size: 16)) +
                             Text(score.readingScore ?? "N/A")
                                .font(Font.robotoBold(size: 16))
                            )
                            (Text("Writing: ")
                                .font(Font.robotoRegular(size: 16)) +
                             Text(score.writingScore ?? "N/A")
                                .font(Font.robotoBold(size: 16))
                            )
                        }
                    
                } else {
                    Text("No SAT data available.")
                        .font(Font.robotoMedium(size: 16))
                }
            }
            .padding()
        }
        .navigationTitle("Details")
        .task {
            await viewModel.fetchSATScore(for: school.dbn)
        }
    }
}


