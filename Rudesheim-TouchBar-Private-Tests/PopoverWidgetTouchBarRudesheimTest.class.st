Class {
	#name : 'PopoverWidgetTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-TouchBar-Private-Tests-Widget',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Widget'
}

{ #category : 'tests' }
PopoverWidgetTouchBarRudesheimTest >> testCannotBeScrolled [
	self
		should:
		[
			Rudesheim TouchBar PopoverWidget new
				addViewsTo:	'stack view'.
		]
		raise:	Rudesheim TouchBar Error ScrolledPopover.
]

{ #category : 'tests' }
PopoverWidgetTouchBarRudesheimTest >> testCannotBeShownInAPopover [
	self
		should:
		[
			Rudesheim TouchBar PopoverWidget new ensureShowableInPopover.
		]
		raise:	Rudesheim TouchBar Error NestedPopover.
]
