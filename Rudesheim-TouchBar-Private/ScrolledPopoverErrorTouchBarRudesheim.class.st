"
Signalled when a popover is inside a scrollable layout. A popover opens from an item of a Touch Bar, which a scrolled view is not.
"
Class {
	#name : 'ScrolledPopoverErrorTouchBarRudesheim',
	#superclass : 'AbstractErrorTouchBarRudesheim',
	#category : 'Rudesheim-TouchBar-Private-Error',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Error'
}

{ #category : 'accessing' }
ScrolledPopoverErrorTouchBarRudesheim >> messageText [
	^ 'Touch Bar cannot open a popover from a scrolled view'.
]
