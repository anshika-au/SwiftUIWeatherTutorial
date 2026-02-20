//
//  ContentView.swift
//  SwiftUICustomizeViewWithProperties
//
//  Created by anshika kalra on 20/2/2026.
//

import SwiftUI

struct ContentView: View {
    let viewModel = WeekForecastViewModel()
    var body: some View {
        HStack(spacing: 10) {
            ForEach(viewModel.dailyForecasts) { day in
                DayForecastView(viewModel: DayForecastViewModel(dayForecast: day))
            }
        }
    }
}

struct DayForecastView: View {
    let viewModel: DayForecastViewModel
    var body: some View {
        VStack {
            Text(viewModel.dayForecast.day)
            Image(systemName: viewModel.dayForecast.icon)
            Text(viewModel.dayForecast.highTempratureDisplay)
                .foregroundStyle(viewModel.highTempratureDisplayColor)
            Text(viewModel.dayForecast.lowTemperatureDisplay)
                .foregroundStyle(viewModel.lowTempratureDisplayColor)
        }
    }
}

struct DayForecastViewModel {
    let dayForecast: DayForecastModel
    
    var highTempratureDisplayColor: Color {
        color(for: dayForecast.highTemprature)
    }
    
    var lowTempratureDisplayColor: Color {
        color(for: dayForecast.lowTemprature)
    }
    
    private func color(for temperature: Double) -> Color {
        temperature > 20 ? .red : .blue
    }
}

struct DayForecastModel: Identifiable {
    let id = UUID()
    var day: String
    var highTemprature: Double
    var lowTemprature: Double
    var icon: String
    
    var highTempratureDisplay: String {
        highTemprature.asTemprature
    }
    
    var lowTemperatureDisplay: String {
        lowTemprature.asTemprature
    }
}

struct WeekForecastViewModel {
    let dailyForecasts: [DayForecastModel] = [
        .init(day: "Sun", highTemprature: 25, lowTemprature: 20, icon: "sun.max"),
        .init(day: "Mon", highTemprature: 26, lowTemprature: 21, icon: "cloud.rain"),
    ]
}

extension Double {
    var asTemprature: String {
        Measurement(value: self, unit: UnitTemperature.celsius).formatted()
    }
}

#Preview {
    ContentView()
}
