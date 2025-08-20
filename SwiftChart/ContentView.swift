//
//  ContentView.swift
//  SwiftChart
//
//  Created by Ryan Phan on 8/20/25.
//

import SwiftUI
import Charts

struct SalesData: Identifiable {
    let id = UUID()
    let day: String
    let sales: Int
}

let sampleData = [
    SalesData(day: "Mon", sales: 150),
    SalesData(day: "Tue", sales: 220),
    SalesData(day: "Wed", sales: 180),
]

struct ContentView: View {
    var body: some View {
        Chart() {
            ForEach(sampleData) { data in
//                BarMark(
//                    x: .value("Day", data.day),
//                    y: .value("Sales", data.sales)
//                )
                LineMark(
                    x: .value("Day", data.day),
                    y: .value("Sales", data.sales)
                )
                PointMark(
                    x: .value("Day", data.day),
                    y: .value("Sales", data.sales)
                )
            }

        }
        .frame(height: 200)
    }
}

#Preview {
    ContentView()
}
