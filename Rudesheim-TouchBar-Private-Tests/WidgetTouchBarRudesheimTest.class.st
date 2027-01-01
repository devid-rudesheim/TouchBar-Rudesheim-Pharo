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

{ #category : 'tests' }
WidgetTouchBarRudesheimTest >> testNilIdentifierIsRejected [
	self
		should:
		[
			Rudesheim TouchBar Widget new
				identifier:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
WidgetTouchBarRudesheimTest >> testNilItemIsRejected [
	self
		should:
		[
			Rudesheim TouchBar Widget new
				item:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]
