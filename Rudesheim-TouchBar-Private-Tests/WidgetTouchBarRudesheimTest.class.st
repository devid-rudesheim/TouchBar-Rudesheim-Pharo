Class {
	#name : 'WidgetTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-TouchBar-Private-Tests-Widget',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Widget'
}

{ #category : 'tests' }
WidgetTouchBarRudesheimTest >> testIdentifierAndItemAreKept [
	|
		widget
	|

	widget :=
		Rudesheim TouchBar Widget
			identifier:	'first'
			item:	'button'.

	self
		assert:	widget identifier
		equals:	'first';
		assert:	widget item
		equals:	'button';
		yourself.
]
