Class {
	#name : 'TouchBarRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-TouchBar-Private-Tests-Namespace',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Namespace'
}

{ #category : 'tests' }
TouchBarRudesheimTest >> testNewIsNotImplemented [
	self
		should:
		[
			Rudesheim TouchBar new.
		]
		raise:	ShouldNotImplement.
]
