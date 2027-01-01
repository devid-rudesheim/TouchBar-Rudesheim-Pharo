Class {
	#name : 'ErrorTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-TouchBar-Private-Tests-Error',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Error'
}

{ #category : 'tests' }
ErrorTouchBarRudesheimTest >> testTargetClassError [
	self
		assert:	Rudesheim TouchBar TargetClassError new messageText
		equals:	'the Objective-C target class is already registered in this process'.

	self
		assert:	Rudesheim TouchBar TargetClassError superclass
		equals:	Rudesheim TouchBar Error.
]

{ #category : 'tests' }
ErrorTouchBarRudesheimTest >> testUnsupportedLayoutError [
	self
		assert:	Rudesheim TouchBar UnsupportedLayoutError new messageText
		equals:	'Touch Bar supports only horizontal box layouts'.

	self
		assert:	Rudesheim TouchBar UnsupportedLayoutError superclass
		equals:	Rudesheim TouchBar Error.
]
