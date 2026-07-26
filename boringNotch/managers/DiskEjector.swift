{\rtf1\ansi\ansicpg1252\cocoartf2870
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\paperw11900\paperh16840\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\pard\tx720\tx1440\tx2160\tx2880\tx3600\tx4320\tx5040\tx5760\tx6480\tx7200\tx7920\tx8640\pardirnatural\partightenfactor0

\f0\fs24 \cf0 import Foundation\
import AppKit\
\
struct DiskEjector \{\
    /// Thao t\'e1c ng\uc0\u7855 t k\u7871 t n\u7889 i an to\'e0n cho t\u7845 t c\u7843  \u7893  c\u7913 ng ngo\'e0i (SSD/HDD)\
    static func ejectAllExternalDisks() \{\
        let keys: [URLResourceKey] = [.volumeIsEjectableKey, .volumeIsRemovableKey, .volumeNameKey]\
        let fileManager = FileManager.default\
        \
        guard let mountedVolumes = fileManager.mountedVolumeURLs(includingResourceValuesForKeys: keys, options: .skipHiddenVolumes) else \{\
            return\
        \}\
        \
        var ejectedCount = 0\
        \
        for volumeURL in mountedVolumes \{\
            do \{\
                let resourceValues = try volumeURL.resourceValues(forKeys: Set(keys))\
                let isEjectable = resourceValues.volumeIsEjectable ?? false\
                let isRemovable = resourceValues.volumeIsRemovable ?? false\
                \
                if isEjectable || isRemovable \{\
                    try NSWorkspace.shared.unmountAndEjectDevice(at: volumeURL)\
                    ejectedCount += 1\
                \}\
            \} catch \{\
                print("L\uc0\u7895 i ng\u7855 t k\u7871 t n\u7889 i \u7893  c\u7913 ng \\(volumeURL.lastPathComponent): \\(error)")\
            \}\
        \}\
        \
        // Hi\uc0\u7875 n th\u7883  th\'f4ng b\'e1o Toast / System Notification\
        let notification = NSUserNotification()\
        notification.title = "Boring Notch"\
        if ejectedCount > 0 \{\
            notification.informativeText = "\uc0\u272 \'e3 ng\u7855 t k\u7871 t n\u7889 i an to\'e0n \\(ejectedCount) \u7893  c\u7913 ng ngo\'e0i."\
        \} else \{\
            notification.informativeText = "Kh\'f4ng t\'ecm th\uc0\u7845 y \u7893  c\u7913 ng ngo\'e0i n\'e0o."\
        \}\
        NSUserNotificationCenter.default.deliver(notification)\
    \}\
\}}