Class {
	#name : 'BoxAdapterTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-TouchBar-Private-Tests-Adapter',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Adapter'
}

{ #category : 'tests' }
BoxAdapterTouchBarRudesheimTest >> testHorizontalLayoutIsKept [
	|
		adapter
		layout
	|

	adapter := Rudesheim TouchBar BoxAdapter new.
	layout := SpBoxLayout newLeftToRight.

	adapter
		layout:	layout.

	self
		assert:	adapter layout
		equals:	layout.
]

{ #category : 'tests' }
BoxAdapterTouchBarRudesheimTest >> testIsSpLayout [
	self
		assert:	Rudesheim TouchBar BoxAdapter new isSpLayout.
]

{ #category : 'tests' }
BoxAdapterTouchBarRudesheimTest >> testVerticalLayoutIsRejected [
	|
		adapter
	|

	adapter := Rudesheim TouchBar BoxAdapter new.

	self
		should:
		[
			adapter
				layout:	SpBoxLayout newTopToBottom.
		]
		raise:	Rudesheim TouchBar Error UnsupportedLayout.

	self
		assert:	adapter layout
		equals:	nil.
]
