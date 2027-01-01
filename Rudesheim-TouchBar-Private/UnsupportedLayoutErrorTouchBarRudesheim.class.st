"
Signalled when a Spec2 layout is used that the Touch Bar cannot show. The Touch Bar is a single horizontal row, so only left-to-right box layouts are supported.
"
Class {
	#name : 'UnsupportedLayoutErrorTouchBarRudesheim',
	#superclass : 'AbstractErrorTouchBarRudesheim',
	#category : 'Rudesheim-TouchBar-Private-Error',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Error'
}

{ #category : 'accessing' }
UnsupportedLayoutErrorTouchBarRudesheim >> messageText [
	^ 'Touch Bar supports only horizontal box layouts'.
]
