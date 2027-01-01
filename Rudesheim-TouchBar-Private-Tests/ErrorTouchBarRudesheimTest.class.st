Class {
	#name : 'ErrorTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-TouchBar-Private-Tests-Error',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Error'
}

{ #category : 'tests' }
ErrorTouchBarRudesheimTest >> testNewIsNotImplemented [
	self
		should:
		[
			Rudesheim TouchBar Error new.
		]
		raise:	ShouldNotImplement.
]

{ #category : 'tests' }
ErrorTouchBarRudesheimTest >> testSignalAbstract [
	self
		should:
		[
			Rudesheim TouchBar Error Abstract signal.
		]
		raise:	Rudesheim TouchBar Error Abstract.
]

{ #category : 'tests' }
ErrorTouchBarRudesheimTest >> testSignalNestedPopover [
	self
		should:
		[
			Rudesheim TouchBar Error NestedPopover signal.
		]
		raise:	Rudesheim TouchBar Error NestedPopover.
]

{ #category : 'tests' }
ErrorTouchBarRudesheimTest >> testSignalScrolledPopover [
	self
		should:
		[
			Rudesheim TouchBar Error ScrolledPopover signal.
		]
		raise:	Rudesheim TouchBar Error ScrolledPopover.
]

{ #category : 'tests' }
ErrorTouchBarRudesheimTest >> testTargetClassError [
	self
		assert:	Rudesheim TouchBar Error TargetClass new messageText
		equals:	'the Objective-C target class is already registered in this process'.
]

{ #category : 'tests' }
ErrorTouchBarRudesheimTest >> testUnsupportedLayoutError [
	self
		assert:	Rudesheim TouchBar Error UnsupportedLayout new messageText
		equals:	'Touch Bar supports only horizontal box layouts'.
]
