//
//  ScannerView.swift
//  BarcodeScanner
//
//  Created by Jordan Austin on 1/3/26.
//

import SwiftUI

struct ScannerView: UIViewControllerRepresentable {
    
    @Binding var scannedCode: String
    @Binding var alertItem: AlertItem?
    
    func makeCoordinator() -> Coordinator {
        Coordinator(scannerView: self)
    }
    
    func makeUIViewController(context: Context) -> ScannerVC {
        ScannerVC(scannerDelegate: context.coordinator)
    }
    
    func updateUIViewController(_ uiViewController: ScannerVC, context: Context) {
        // Update the view controller if needed
    }
    final class Coordinator: NSObject, ScannerVCDelegate {
        private let scannerView : ScannerView
        init(scannerView: ScannerView) {
            self.scannerView = scannerView
        }
        func didFind(barcode: String) {
            scannerView.scannedCode = barcode
        }
        func didSurface(error: CameraError2) {
            switch error {
                case .invalidDeviceInput:
                    scannerView.alertItem = AlertContext.invalidDeviceInput
                case .invalidScannedValue:
                    scannerView.alertItem = AlertContext.invalidScannedType
                default:
                    return
            }
        }
    }
}

#Preview {
    ScannerView(scannedCode: .constant(""), alertItem: .constant(nil))
}
