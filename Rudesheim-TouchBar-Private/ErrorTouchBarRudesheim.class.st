"
Namespace of the errors signalled by Rudesheim TouchBar, reached as Rudesheim TouchBar Error.
"
Class {
	#name : 'ErrorTouchBarRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-TouchBar-Private-Error',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Error'
}

{ #category : 'namespace' }
ErrorTouchBarRudesheim class >> Abstract [
	^ AbstractErrorTouchBarRudesheim.
]

{ #category : 'namespace' }
ErrorTouchBarRudesheim class >> NestedPopover [
	^ NestedPopoverErrorTouchBarRudesheim.
]

{ #category : 'namespace' }
ErrorTouchBarRudesheim class >> ScrolledPopover [
	^ ScrolledPopoverErrorTouchBarRudesheim.
]

{ #category : 'namespace' }
ErrorTouchBarRudesheim class >> TargetClass [
	^ TargetClassErrorTouchBarRudesheim.
]

{ #category : 'namespace' }
ErrorTouchBarRudesheim class >> UnsupportedLayout [
	^ UnsupportedLayoutErrorTouchBarRudesheim.
]
