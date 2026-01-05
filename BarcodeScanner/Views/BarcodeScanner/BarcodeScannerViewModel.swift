//
//  BarcodeScannerViewModel.swift
//  BarcodeScanner
//
//  Created by Jordan Austin on 1/4/26.
//

import SwiftUI
internal import Combine

final class BarcodeScannerViewModel: ObservableObject {
    @Published var scannedCode = ""
    @Published var alertItem : AlertItem?
    
    var statusText: String {
        scannedCode.isEmpty ? "Not yet scanned" : scannedCode
    }
    
    var statusColor: Color {
        scannedCode.isEmpty ? .blue : .green
    }
    
    
}
