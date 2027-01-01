"
Holds the Objective-C object that receives every Touch Bar action, the FFI callback behind it and the Smalltalk handler registered for each item. The Objective-C class is registered once per process and its method points at the callback, so there is one instance, #uniqueInstance. None of these handles survive an image restart, so the instance is dropped on startup.
"
Class {
	#name : 'ActionTargetTouchBarRudesheim',
	#superclass : 'Object',
	#instVars : [
		'objectiveCTarget',
		'callback',
		'handlers',
		'logBlock'
	],
	#classInstVars : [
		'uniqueInstance'
	],
	#category : 'Rudesheim-TouchBar-Private-Action',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Action'
}

{ #category : 'accessing' }
ActionTargetTouchBarRudesheim class >> actionSelector [
	^ #action:.
]

{ #category : 'accessing' }
ActionTargetTouchBarRudesheim class >> defaultUniqueInstance [
	^ self new.
]

{ #category : 'class initialization' }
ActionTargetTouchBarRudesheim class >> initialize [
	SessionManager default
		registerSystemClassNamed:	self name.
]

{ #category : 'accessing' }
ActionTargetTouchBarRudesheim class >> objectiveCClassName [
	^ 'RudesheimTouchBarTarget'.
]

{ #category : 'system startup' }
ActionTargetTouchBarRudesheim class >> startUp: anIsImageStartingBoolean [
	uniqueInstance := nil.
]

{ #category : 'accessing' }
ActionTargetTouchBarRudesheim class >> typeEncoding [
	^ 'v@:@'.
]

{ #category : 'accessing' }
ActionTargetTouchBarRudesheim class >> uniqueInstance [
	^ uniqueInstance
		ifNil:
		[
			uniqueInstance := self defaultUniqueInstance assertNotNilRudesheim.
		].
]

{ #category : 'accessing' }
ActionTargetTouchBarRudesheim >> callback [
	^ callback
		ifNil:
		[
			callback := self defaultCallback assertNotNilRudesheim.
		].
]

{ #category : 'defaults' }
ActionTargetTouchBarRudesheim >> defaultCallback [
	^ FFICallback
		signature:	#( void #(void #* receiver #, void #* command #, void #* sender) )
		block:
		[ :aReceiverExternalAddress :aCommandExternalAddress :aSenderExternalAddress |
			self
				dispatch:	aSenderExternalAddress.
		].
]

{ #category : 'defaults' }
ActionTargetTouchBarRudesheim >> defaultHandlers [
	^ Dictionary new.
]

{ #category : 'defaults' }
ActionTargetTouchBarRudesheim >> defaultLogBlock [
	^
	[ :aMessageString |
		Transcript
			crShow:	aMessageString.
	].
]

{ #category : 'defaults' }
ActionTargetTouchBarRudesheim >> defaultObjectiveCTarget [
	self registerObjectiveCClass.

	^
	(
		Rudesheim ObjectiveC Class
			named:	self class objectiveCClassName
	) alloc init.
]

{ #category : 'events' }
ActionTargetTouchBarRudesheim >> dispatch: aSenderExternalAddress [
	self handlers
		at:	aSenderExternalAddress asInteger
		ifPresent:
		[ :aHandlerBlockClosure |
			^
			[
				aHandlerBlockClosure
					value:	aSenderExternalAddress.
			]
				on:	Error
				do:
				[ :anError |
					self
						log:	'handler error: ' , anError messageText printString.
				].
		].

	^ self
		log:	'unknown sender ' , aSenderExternalAddress asInteger printString.
]

{ #category : 'accessing' }
ActionTargetTouchBarRudesheim >> handlers [
	^ handlers
		ifNil:
		[
			handlers := self defaultHandlers assertNotNilRudesheim.
		].
]

{ #category : 'logging' }
ActionTargetTouchBarRudesheim >> log: aMessageString [
	^ self logBlock
		value:	aMessageString.
]

{ #category : 'accessing' }
ActionTargetTouchBarRudesheim >> logBlock [
	^ logBlock
		ifNil:
		[
			logBlock := self defaultLogBlock assertNotNilRudesheim.
		].
]

{ #category : 'accessing' }
ActionTargetTouchBarRudesheim >> logBlock: aLogBlockBlockClosure [
	logBlock := aLogBlockBlockClosure assertNotNilRudesheim.
]

{ #category : 'accessing' }
ActionTargetTouchBarRudesheim >> objectiveCTarget [
	^ objectiveCTarget
		ifNil:
		[
			objectiveCTarget := self defaultObjectiveCTarget assertNotNilRudesheim.
		].
]

{ #category : 'registration' }
ActionTargetTouchBarRudesheim >> registerObjectiveCClass [
	|
		library
		classAddress
	|

	library := Rudesheim ObjectiveC Library uniqueInstance.

	classAddress :=
		library
			allocateClassPair:
			(
				library
					lookupClass:	'NSObject'
			)
			name:	self class objectiveCClassName
			extraBytes:	0.

	classAddress isNull
		ifTrue:
		[
			^ Rudesheim TouchBar Error TargetClass signal.
		].

	library
		addMethodTo:	classAddress
		selector:
		(
			library
				registerSelector:	self class actionSelector asString
		)
		implementation:	self callback
		signature:	self class typeEncoding.

	library
		registerClassPair:	classAddress.
]

{ #category : 'wiring' }
ActionTargetTouchBarRudesheim >> wire: anItemObjectObjectiveCRudesheim
onAction: aHandlerBlockClosure [
	anItemObjectObjectiveCRudesheim
		setTarget:	self objectiveCTarget;
		setAction:	self class actionSelector.

	self handlers
		at:	anItemObjectObjectiveCRudesheim address asInteger
		put:	aHandlerBlockClosure.
]
