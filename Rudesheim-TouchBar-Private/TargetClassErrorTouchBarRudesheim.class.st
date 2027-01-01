"
Signalled when the Objective-C class that receives the Touch Bar actions cannot be registered, because a class of that name already exists in the process.
"
Class {
	#name : 'TargetClassErrorTouchBarRudesheim',
	#superclass : 'AbstractErrorTouchBarRudesheim',
	#category : 'Rudesheim-TouchBar-Private-Error',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Error'
}

{ #category : 'accessing' }
TargetClassErrorTouchBarRudesheim >> messageText [
	^ 'the Objective-C target class is already registered in this process'.
]
