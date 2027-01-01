"
What the tests that need the Objective-C runtime of macOS share.
"
Trait {
	#name : 'TMacTestTouchBarRudesheimTest',
	#category : 'Rudesheim-TouchBar-Private-Tests-Support',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Support'
}

{ #category : 'building' }
TMacTestTouchBarRudesheimTest >> newDemoPresenter [
	|
		application
	|

	application := SpApplication new.

	application
		useBackend:	#TouchBar.

	^ Rudesheim TouchBar Presenter Demo
		newApplication:	application.
]
