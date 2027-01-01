Class {
	#name : 'BridgeTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-TouchBar-Private-Tests-Bridge',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Bridge'
}

{ #category : 'tests' }
BridgeTouchBarRudesheimTest >> testIdentifiersAreUnique [
	|
		bridge
		first
		second
	|

	bridge := Rudesheim TouchBar Bridge new.
	first := bridge newIdentifier.
	second := bridge newIdentifier.

	self
		deny:	first = second.
]

{ #category : 'tests' }
BridgeTouchBarRudesheimTest >> testIdentifiersStartAtOne [
	self
		assert:	Rudesheim TouchBar Bridge new newIdentifier
		equals:	'rudesheim.touchbar.item.1'.
]

{ #category : 'tests' }
BridgeTouchBarRudesheimTest >> testNilCounterIsRejected [
	self
		should:
		[
			Rudesheim TouchBar Bridge new
				counter:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
BridgeTouchBarRudesheimTest >> testTargetIsTheUniqueActionTarget [
	self
		assert:	Rudesheim TouchBar Bridge new target
		equals:	Rudesheim TouchBar ActionTarget uniqueInstance.
]

{ #category : 'tests' }
BridgeTouchBarRudesheimTest >> testUniqueInstanceIsShared [
	self
		assert:	Rudesheim TouchBar Bridge uniqueInstance
		equals:	Rudesheim TouchBar Bridge uniqueInstance.
]
