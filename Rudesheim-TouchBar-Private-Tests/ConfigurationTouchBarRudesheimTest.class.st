Class {
	#name : 'ConfigurationTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-TouchBar-Private-Tests-Backend',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Backend'
}

{ #category : 'tests' }
ConfigurationTouchBarRudesheimTest >> testConfigure [
	self
		shouldnt:
		[
			Rudesheim TouchBar Configuration new
				configure:	SpApplication new.
		]
		raise:	Error.
]
