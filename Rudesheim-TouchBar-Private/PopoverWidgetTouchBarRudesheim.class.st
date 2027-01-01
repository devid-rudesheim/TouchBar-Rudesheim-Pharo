"
The widget of a popover button. It cannot be an item of the content of another popover.
"
Class {
	#name : 'PopoverWidgetTouchBarRudesheim',
	#superclass : 'WidgetTouchBarRudesheim',
	#category : 'Rudesheim-TouchBar-Private-Widget',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Widget'
}

{ #category : 'building' }
PopoverWidgetTouchBarRudesheim >> addViewsTo: aStackViewObjectObjectiveCRudesheim [
	^ Rudesheim TouchBar Error ScrolledPopover signal.
]

{ #category : 'testing' }
PopoverWidgetTouchBarRudesheim >> ensureShowableInPopover [
	^ Rudesheim TouchBar Error NestedPopover signal.
]
