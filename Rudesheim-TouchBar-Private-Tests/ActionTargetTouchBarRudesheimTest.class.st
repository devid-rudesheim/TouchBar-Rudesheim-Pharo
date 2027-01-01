Class {
	#name : 'ActionTargetTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#instVars : [
		'target',
		'logged'
	],
	#category : 'Rudesheim-TouchBar-Private-Tests-Action',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Action'
}

{ #category : 'accessing' }
ActionTargetTouchBarRudesheimTest >> logged [
	^ logged
		ifNil:
		[
			logged := OrderedCollection new assertNotNilRudesheim.
		].
]

{ #category : 'running' }
ActionTargetTouchBarRudesheimTest >> setUp [
	super setUp.

	self
		target:	Rudesheim TouchBar ActionTarget new.

	self target
		logBlock:
		[ :aMessageString |
			self logged
				add:	aMessageString.
		].
]

{ #category : 'accessing' }
ActionTargetTouchBarRudesheimTest >> target [
	^ target.
]

{ #category : 'accessing' }
ActionTargetTouchBarRudesheimTest >> target: anActionTargetActionTargetTouchBarRudesheim [
	target := anActionTargetActionTargetTouchBarRudesheim assertNotNilRudesheim.
]

{ #category : 'tests' }
ActionTargetTouchBarRudesheimTest >> testActionSelector [
	self
		assert:	Rudesheim TouchBar ActionTarget actionSelector
		equals:	#action:.
]

{ #category : 'tests' }
ActionTargetTouchBarRudesheimTest >> testDispatchLogsAHandlerError [
	self target handlers
		at:	42
		put:
		[ :aSenderExternalAddress |
			self
				error:	'boom'.
		].

	self target
		dispatch:
		(
			ExternalAddress
				fromAddress:	42
		).

	self
		assert:	self logged asArray
		equals:
		{
			'handler error: ''boom'''
		}.
]

{ #category : 'tests' }
ActionTargetTouchBarRudesheimTest >> testDispatchLogsAnUnknownSender [
	self target
		dispatch:
		(
			ExternalAddress
				fromAddress:	7
		).

	self
		assert:	self logged asArray
		equals:
		{
			'unknown sender 7'
		}.
]

{ #category : 'tests' }
ActionTargetTouchBarRudesheimTest >> testDispatchRunsTheHandlerOfTheSender [
	|
		received
		sender
	|

	sender :=
		ExternalAddress
			fromAddress:	42.

	self target handlers
		at:	42
		put:
		[ :aSenderExternalAddress |
			received := aSenderExternalAddress.
		].

	self target
		dispatch:	sender.

	self
		assert:	received
		equals:	sender.

	self
		assert:	self logged
		equals:	OrderedCollection new.
]

{ #category : 'tests' }
ActionTargetTouchBarRudesheimTest >> testNilLogBlockIsRejected [
	self
		should:
		[
			self target
				logBlock:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
ActionTargetTouchBarRudesheimTest >> testTypeEncoding [
	self
		assert:	Rudesheim TouchBar ActionTarget typeEncoding
		equals:	'v@:@'.
]
