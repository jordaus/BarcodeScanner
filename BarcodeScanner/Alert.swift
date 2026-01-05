//
//  Alert.swift
//  BarcodeScanner
//
//  Created by Jordan Austin on 1/4/26.
//

import Foundation
import SwiftUI

struct AlertItem : Identifiable {
    let id = UUID()
    let title: String
    let message: String
    let dismissButton: Alert.Button
}

struct AlertContext {
    static let invalidDeviceInput = AlertItem(title: "Invalid Device Input", message: "The camera is not available on this device.", dismissButton: .default(Text("OK")))
    
    static let invalidScannedType = AlertItem(title: "Invalid Scan", message: "The scanned value is not valid. Please try again.", dismissButton: .default(Text("OK")))
}
