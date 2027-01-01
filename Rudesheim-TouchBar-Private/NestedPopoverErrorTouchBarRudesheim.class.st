"
Signalled when a popover button is inside the content of another popover button. AppKit closes both popovers when the inner one is opened, so such a Touch Bar cannot be shown.
"
Class {
	#name : 'NestedPopoverErrorTouchBarRudesheim',
	#superclass : 'AbstractErrorTouchBarRudesheim',
	#category : 'Rudesheim-TouchBar-Private-Error',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Error'
}

{ #category : 'accessing' }
NestedPopoverErrorTouchBarRudesheim >> messageText [
	^ 'Touch Bar cannot open a popover from inside a popover'.
]
