Class {
	#name : 'ContainerWidgetTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-TouchBar-Private-Tests-Widget',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Widget'
}

{ #category : 'tests' }
ContainerWidgetTouchBarRudesheimTest >> testChildrenStartEmpty [
	self
		assert:	Rudesheim TouchBar ContainerWidget new children isEmpty.
]
