"
The single connection between Spec2 and the Touch Bar of the running application: the identifier counter, the installation of an NSTouchBar and the wiring of items to the action target.
"
Class {
	#name : 'BridgeTouchBarRudesheim',
	#superclass : 'Object',
	#instVars : [
		'counter'
	],
	#classInstVars : [
		'uniqueInstance'
	],
	#category : 'Rudesheim-TouchBar-Private-Bridge',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Bridge'
}

{ #category : 'accessing' }
BridgeTouchBarRudesheim class >> defaultUniqueInstance [
	^ self new.
]

{ #category : 'accessing' }
BridgeTouchBarRudesheim class >> uniqueInstance [
	^ uniqueInstance
		ifNil:
		[
			uniqueInstance := self defaultUniqueInstance assertNotNilRudesheim.
		].
]

{ #category : 'accessing' }
BridgeTouchBarRudesheim >> application [
	^
	(
		Rudesheim ObjectiveC Class
			named:	'NSApplication'
	) sharedApplication.
]

{ #category : 'accessing' }
BridgeTouchBarRudesheim >> counter [
	^ counter
		ifNil:
		[
			counter := self defaultCounter assertNotNilRudesheim.
		].
]

{ #category : 'accessing' }
BridgeTouchBarRudesheim >> counter: aCounterInteger [
	counter := aCounterInteger assertNotNilRudesheim.
]

{ #category : 'defaults' }
BridgeTouchBarRudesheim >> defaultCounter [
	^ 0.
]

{ #category : 'installation' }
BridgeTouchBarRudesheim >> installTouchBar: aTouchBarObjectObjectiveCRudesheim [
	self application
		setTouchBar:	aTouchBarObjectObjectiveCRudesheim.
]

{ #category : 'accessing' }
BridgeTouchBarRudesheim >> logBlock: aLogBlockBlockClosure [
	self target
		logBlock:	aLogBlockBlockClosure.
]

{ #category : 'identifiers' }
BridgeTouchBarRudesheim >> newIdentifier [
	self
		counter:	self counter + 1.

	^ 'rudesheim.touchbar.item.' , self counter printString.
]

{ #category : 'accessing' }
BridgeTouchBarRudesheim >> target [
	^ Rudesheim TouchBar ActionTarget uniqueInstance.
]

{ #category : 'installation' }
BridgeTouchBarRudesheim >> uninstallTouchBar [
	"Objective-C removes the Touch Bar of the application when it receives nil."
	self application
		setTouchBar:	nil.
]

{ #category : 'wiring' }
BridgeTouchBarRudesheim >> wire: anItemObjectObjectiveCRudesheim
onAction: aHandlerBlockClosure [
	self target
		wire:	anItemObjectObjectiveCRudesheim
		onAction:	aHandlerBlockClosure.
]
