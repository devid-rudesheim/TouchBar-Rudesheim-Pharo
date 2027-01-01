Class {
	#name : 'BackendTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-TouchBar-Private-Tests-Backend',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Backend'
}

{ #category : 'tests' }
BackendTouchBarRudesheimTest >> testBackendName [
	self
		assert:	Rudesheim TouchBar Backend backendName
		equals:	#TouchBar.
]

{ #category : 'tests' }
BackendTouchBarRudesheimTest >> testDeferRunsTheBlock [
	self
		assert:
		(
			Rudesheim TouchBar Backend new
				defer:
				[
					42.
				]
		)
		equals:	42.
]
