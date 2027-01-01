"
Base of the tests that need the Objective-C runtime of macOS. They are skipped on other platforms.
"
Class {
	#name : 'MacTestTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-TouchBar-Private-Tests-Support',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Support'
}

{ #category : 'testing' }
MacTestTouchBarRudesheimTest class >> isAbstract [
	^ self == MacTestTouchBarRudesheimTest.
]

{ #category : 'building' }
MacTestTouchBarRudesheimTest >> newDemoPresenter [
	|
		application
	|

	application := SpApplication new.

	application
		useBackend:	#TouchBar.

	^ Rudesheim TouchBar Presenter Demo
		newApplication:	application.
]

{ #category : 'running' }
MacTestTouchBarRudesheimTest >> setUp [
	super setUp.

	OSPlatform current isMacOS
		ifFalse:
		[
			^ self skip.
		].
]
