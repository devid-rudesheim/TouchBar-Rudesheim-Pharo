Class {
	#name : 'ScrollableWidgetTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-TouchBar-Private-Tests-Widget',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Widget'
}

{ #category : 'tests' }
ScrollableWidgetTouchBarRudesheimTest >> testNilStackViewIsRejected [
	self
		should:
		[
			Rudesheim TouchBar ScrollableWidget new
				stackView:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
ScrollableWidgetTouchBarRudesheimTest >> testStackViewIsKept [
	self
		assert:
		(
			Rudesheim TouchBar ScrollableWidget
				identifier:	'first'
				item:	'scroll view'
				stackView:	'stack view'
		) stackView
		equals:	'stack view'.
]
