//
//  Ex+Name.swift
//  SunionBluetoothTool
//
//  Created by Cthiisway on 2024/3/26.
//

import Foundation

extension BluetoothService {
    
  
    func V3getDeviceName() {
        guard let peripheral = connectedPeripheral, let characteristic = writableCharacteristic, let aes2key = sessionKey() else {
            return
        }
        action = .v3
        let command = CommandService.shared.createAction(with: .D0, key: aes2key)
        peripheral.writeValue(command!, for: characteristic, type: .withoutResponse)
    }
    
    func V3setDeviceName(name: String) {
        guard let peripheral = connectedPeripheral, let characteristic = writableCharacteristic, let aes2key = sessionKey() else {
            return
        }
        action = .v3
        let command = CommandService.shared.createAction(with: .D1(name), key: aes2key)
        peripheral.writeValue(command!, for: characteristic, type: .withoutResponse)
    }
    
}
