//
//  MGMonitorManager.swift
//  MGSDK
//
//  Created by Nicky Y M LIU_SP on 2022/4/19.
//  Copyright © 2022 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit
import libkern

class MGMonitorManager  {
    private var semaphore: DispatchSemaphore?
    private var observer: CFRunLoopObserver?
    private var RunLoopActivity: CFRunLoopActivity?
    private var start: Bool?
    public var delayTime: TimeInterval = 0.8
    
    public static let manager: MGMonitorManager = {
        let instance = MGMonitorManager()
        return instance
    }()
    
    public func startMonitor() {
        #if DEBUG
        if self.observer == nil {
            self.start = true
            self.semaphore = DispatchSemaphore.init(value: 1)
            //启动一条子线程来监听卡顿
            Thread.detachNewThreadSelector(#selector(subThread), toTarget: self, with: nil)
            
            //创建观察者
            var context = CFRunLoopObserverContext.init(version: 0, info: nil, retain: nil, release: nil, copyDescription: nil)
            self.observer = CFRunLoopObserverCreate(kCFAllocatorDefault, CFRunLoopActivity.allActivities.rawValue, true, 0, {(observer, activity, pointer) in
                //RunLoop状态改变的回调
                MGMonitorManager.manager.RunLoopActivity = activity
                MGMonitorManager.manager.semaphore?.signal()
            }, &context)
            //将观察者添加在主线程RunLoop的commonModes模式下面
            CFRunLoopAddObserver(CFRunLoopGetMain(), self.observer, CFRunLoopMode.commonModes)
        }
        #endif
    }
    
    public func stopMonitor() {
        if self.observer != nil {
            self.start = false
            CFRunLoopRemoveObserver(CFRunLoopGetMain(), self.observer!, CFRunLoopMode.commonModes)
            self.observer = nil
        }
    }
    
    @objc func subThread() {
        while self.start! {
            //这里设置的阈值为500毫秒。阈值不宜设置的太小，太小会检测到一些用户无感的卡顿。也不宜设置的太大，太大了也会错过一些明显的卡顿
            let wait = self.semaphore?.wait(timeout: .now() + delayTime)
            if wait == DispatchTimeoutResult.timedOut {
                if self.observer != nil {
                    if (self.RunLoopActivity == CFRunLoopActivity.beforeSources || self.RunLoopActivity == CFRunLoopActivity.afterWaiting) && self.start == true {
                        /*
                         这里检测到卡顿，可以打印堆栈信息查看是在调用哪些方法的时候导致了卡顿。也可以利用PLCrashReporter(https://github.com/microsoft/plcrashreporter) 这个第三方库来协助我们打印堆栈信息。我们需要把堆栈信息发送到服务器以便分析问题
                         */
                        debugPrint("卡顿了")
                    }
                }
            }
        }
    }
}
